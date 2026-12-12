# Illusion of Gaia — MIDI + SoundFont Conversion Pipeline

_Documentation for the BGM → MIDI + SF2 export system in `@gaialabs/core`._

---

## Table of Contents

1. [Pipeline Overview](#pipeline-overview)
2. [BGM Parsing](#bgm-parsing)
3. [N-SPC Disassembly](#n-spc-disassembly)
4. [SoundFont (SF2) Generation](#soundfont-sf2-generation)
5. [MIDI Generation](#midi-generation)
6. [Level and Pan Mapping](#level-and-pan-mapping)
7. [File Inventory](#file-inventory)

---

## Pipeline Overview

```
┌──────────────┐     ┌──────────────┐     ┌─────────────────┐
│ .bgm file    │────→│ parseBgm()   │────→│ decodeBgm()     │
│ (raw binary) │     │ bgm-parser.ts│     │ part-decoder.ts  │
└──────────────┘     └──────────────┘     └────────┬────────┘
                                                    │
                                           DecodedBgm (typed)
                                                    │
                     ┌──────────────────────────────┼──────────────────────┐
                     │                              │                      │
              ┌──────▼──────┐              ┌────────▼────────┐    ┌───────▼───────┐
              │ disassemble │              │ buildMidiTracks │    │ SF2 writer    │
              │ Song()      │              │ mapper.ts       │    │ writer.ts     │
              │ nspc-disasm │              └────────┬────────┘    └───────┬───────┘
              └─────────────┘                       │                     │
                                            MidiTrackData[]       iog-instruments.sf2
                                                    │
                                            ┌───────▼───────┐
                                            │ writeMidi()   │
                                            │ writer.ts     │
                                            └───────┬───────┘
                                                    │
                                              .mid files
```

### Playback chain

```
.mid file + iog-instruments.sf2 → FluidSynth (in VLC or standalone) → audio output
```

---

## BGM Parsing

**Source:** `src/audio/parse/bgm-parser.ts`

### `parseBgm(data: Uint8Array): BgmFile`

Parses the raw `.bgm` binary into structured blocks:

1. Reads blocks sequentially: each has a 4-byte header (`u16 size`, `u16 target`) followed by `size` bytes of payload
2. Stops at the terminator block (`size = 0`)
3. Reads the instrument trailer (count + IDs) after the terminator

### `decodeBgm(bgm: BgmFile, name: string): DecodedBgm`

**Source:** `src/audio/parse/part-decoder.ts`

Interprets the parsed blocks by their ARAM target addresses:

1. Identifies block types by target address (`$1254` → instruments, `$1300` → velocity table, etc.)
2. Parses instrument definitions (6 bytes each)
3. Classifies the layout (`minimal`, `standard`, `extended`, `restart`) from the song basename and block set (the layout selects ARAM addresses only; all songs share one phrase-list interpreter)
4. Calls `disassembleSong()` to decode the sequence data into structured events
5. Returns the complete `DecodedBgm` with all metadata

---

## N-SPC Disassembly

**Source:** `src/audio/parse/nspc-disassembler.ts`

### `disassembleSong(sequenceData, baseAddr, velocityTable, headerType): NspcSong`

1. Reads the phrase-list pointer (first `u16` of the sequence data).
2. Walks the phrase list **exactly like the engine** (ARAM `$0744`–`$0780`):

   | Word | Meaning |
   |------|---------|
   | `≥ $0100` | Pattern address — play it |
   | `$0000` | End of song |
   | `$00nn` + `addr` | Repeat command. The first time it is met the counter is loaded with `nn`; each pass decrements it and jumps to `addr` while it is non-zero, so the body plays `nn + 1` times. `nn = $FF` is the endless song loop |

   Finite repeats are expanded into repeated pattern plays. The endless-loop command splits the plays into an **intro** (before the jump target) and a **loop body** (from the target on). Songs without an endless loop (jingles such as `lolas_melody`, `rebirth`) play once and have no loop body. Single-pattern "minimal" songs are **not** duplicated into a loop.
3. For each pattern, all 8 channels run in parallel. **The pattern ends as soon as the first active channel reaches its `$00` terminator** — longer channels are cut off at that tick, they are not waited for. Channels whose pointer is `0` are silent for the pattern (padded with a rest).
4. Channel state (duration, gate, velocity, per-channel transpose, percussion base) persists across patterns and from intro into loop; the global transpose (`$E9`) is shared by all channels.

### `disassembleTrack(data, baseAddr, trackAddr, velocityTable, initialState?, shared?, maxTicks?)`

Processes a byte stream into `NspcEvent` objects.

#### Byte stream rules (verified against the engine)

| Byte | Meaning |
|------|---------|
| `$01`–`$7F` | Duration. The **next byte is the DV byte if it is `< $80`** (any value, including `$00`): gate fraction = `table[(DV >> 4) & 7]`, velocity = `table[8 + (DV & 15)]` |
| `$80`–`$C7` | Note (pitch + global transpose + channel transpose; `$80` = C1 = MIDI 24) |
| `$C8` | Tie — extends the previous note. After a rest or at a pattern start it behaves as a rest |
| `$C9` | Rest |
| `$CA`–`$DF` | Percussion: instrument = `byte − $CA + percussionBase` (`$FA`), then a note with pitch `$A4` |
| `$E0`–`$FF` | Commands, see [spc-engine.md](spc-engine.md) for the full table |

**Gate / key-off:** a segment's gate is `max(1, (duration × gateFraction) >> 8)`; the voice is also keyed off two ticks before the segment ends (`min(gate, duration − 2)` for durations ≥ 3), unless the next event is a tie. For tied notes the sounding time is `Σ earlier segment durations + key-on length of the LAST segment`.

#### State machine variables (`TrackDisasmState` + `SharedSongState`)

| Variable | Initial | Description |
|----------|---------|-------------|
| `currentDuration` | 48 | Ticks for next note/rest/tie |
| `currentGateFraction` | `$FC` | Gate fraction (0–255) |
| `currentVelocityRaw` | `null` | Raw velocity-table value 0–255 (sticky); converted linearly to MIDI velocity |
| `channelTranspose` | 0 | `$EA` per-channel transpose (semitones) |
| `percussionBase` | 0 | `$FA` percussion instrument base |
| `globalTranspose` (shared) | 0 | `$E9` global transpose |

#### Event types produced

| Event kind | Fields | Triggered by |
|-----------|--------|-------------|
| `note` | `pitch`, `midiNote`, `duration`, `gateTime`, `velocity` | `$80`–`$C7`, `$CA`–`$DF` (+ ties extend the previous note) |
| `rest` | `duration` | `$C9` (and orphan ties) |
| `setInstrument` | `slot` | `$E0` and percussion bytes |
| `tempo` | `value` | `$E7` |
| `mainVolume` | `value` | `$E5` (song volume) |
| `volume` | `value` | `$ED` (channel volume) |
| `pan` | `value` | `$E1` |
| `tuning` | `value` | `$F4` |
| `vibrato` | `delay`, `rate`, `depth` | `$E3` |
| `vibratoOff` | — | `$E4` |
| `echo` | `voiceMask`, `volumeLeft`, `volumeRight` | `$F5` |
| `echoOff` | — | `$F6` |
| `end` | — | `$00` |

Slides and envelopes (`$E2`, `$E6`, `$E8`, `$EE`, `$F1`/`$F2`, `$F8`, `$F9`), tremolo (`$EB`/`$EC`), `$F0`, `$F7` and `$FF` are consumed with the right parameter counts but not modelled in MIDI.

---

## SoundFont (SF2) Generation

**Source:** `src/audio/sf2/writer.ts`

### Sample processing

For each of 60 instruments in `SAMPLE_TABLE`:

1. **Load BRR data** from `.sfx` file (pure BRR blocks, no header)
2. **Decode BRR → PCM** at native 32 kHz (Int16Array)
3. **Compute root key** from instrument pitch:
   ```
   dspPitchAtC4 = ((SPC_FREQ_TABLE_C >> 2) × instrumentPitch) >> 8
   rootKey = round(60 − 12 × log₂(dspPitchAtC4 / 4096))
   ```
4. **Compute fine-tune** correction in cents for the rounding error
5. **Extract ADSR** parameters from definition bytes (converted to SF2 generators by `adsrToSf2Generators`)

### SF2 structure

```
SF2 File
├── INFO chunk (name, version)
├── sdta chunk
│   └── smpl sub-chunk (all PCM samples concatenated, 46 zero-sample padding between each)
└── pdta chunk
    ├── phdr (preset headers — one per instrument)
    ├── pbag (preset bags)
    ├── pmod (preset modulators — empty)
    ├── pgen (preset generators — bank/preset/instrument links)
    ├── inst (instrument headers)
    ├── ibag (instrument bags)
    ├── imod (instrument modulators — empty)
    ├── igen (instrument generators — rootKey, loop, ADSR, fineTune)
    ├── shdr (sample headers — name, rates, loop points)
    └── (terminal records for each sub-chunk)
```

### Generator assignments per instrument

| Generator | ID | Value | Purpose |
|-----------|-----|-------|---------|
| `attackVolEnv` | 34 | timecents | DSP attack (linear), taken from a sample-exact envelope simulation |
| `decayVolEnv` | 36 | timecents | Time for a 100 dB fall (dB-linear) |
| `sustainVolEnv` | 37 | centibels | Sustain attenuation (`SR = 0`), or −100 dB when the DSP keeps fading (`SR > 0`) |
| `releaseVolEnv` | 38 | timecents | ≈ 10 ms (DSP release is −8/sample ≈ 8 ms) |
| `initialAttenuation` | 48 | centibels | Start level of the fitted decay line (`SR > 0` only) |
| `fineTune` | 52 | cents | Fine-pitch correction (−99 to +99) |
| `sampleID` | 53 | index | Must be the last generator of the zone |
| `sampleModes` | 54 | 0 or 1 | 0 = no loop, 1 = loop continuously |

> Earlier revisions emitted generators 33 (`delayVolEnv`), 35 (`holdVolEnv`) and 36 as "sustain" with the wrong rate tables, which left every note at full level forever. The IDs above follow the SF2 2.04 specification.

### ADSR conversion

`adsrToSf2Generators(adsr1, adsr2)` simulates the S-DSP envelope sample-exactly (32 kHz):

```
attack   rate = 2·AR + 1   linear, +32 per step (+1024 at rate 31)
decay    rate = 2·DR + 16  env -= ((env - 1) >> 8) + 1
sustain  rate = SR         same exponential step, entered at env <= (SL + 1) * $100
rate periods (samples): ∞ 2048 1536 1280 1024 768 640 512 384 320 256 192 160 128 96 80
                        64 48 40 32 24 20 16 12 10 8 6 5 4 3 2 1
```

* **Attack:** the simulated time to full scale → `attackVolEnv`.
* **`SR = 0`:** decay to the sustain level, then hold — reproduced exactly (decay time scaled so the level is reached at the simulated moment).
* **`SR > 0`:** the DSP keeps fading in the sustain phase, which SF2 cannot express as a second stage. The post-attack curve (in dB, down to −60 dB or 4 s) is fitted with one straight line; its intercept becomes `initialAttenuation`, its slope the 100 dB decay time, and `sustainVolEnv` is set to −100 dB.

Checked against the exact simulation: Acoustic guitar 1 (`$FF $70`) decays at ≈ 29 dB/s from −3 dB (SNES: −34 dB after 1 s, silent after 2 s); instruments with `ADSR2 = $E0` (woodblock, bongo, chirps, drums) hold full level.

---

## MIDI Generation

**Source:** `src/audio/midi/mapper.ts`, `src/audio/midi/tempo.ts`, `src/audio/midi/writer.ts`

### `buildMidiTracks(decoded: DecodedBgm): MidiTrackData[]`

Converts disassembled N-SPC events to MIDI track data.

#### Processing flow per channel

1. Determine default instrument from `sampleIds[]`
2. Process intro events (if any), collecting notes/controls/programs/pitchBends and the song-wide state (tempo, song volume, echo)
3. Process the loop body **once** (the endless loop is not unrolled)
4. Apply **LEAD_IN_TICKS** (960 MIDI ticks ≈ 1.5 s silence) offset to all events
5. Collect tempo events globally from ALL channels (tempo is global in N-SPC) and deduplicate them (last-at-same-tick wins)
6. Merge channel volume (`$ED`) and song volume (`$E5`) into one CC7 stream per channel; derive each channel's CC91 from the song-wide echo state

#### Event mapping

| N-SPC Event | MIDI Output |
|-------------|------------|
| `note` | Note-on at tick, note-off at tick + `gateTime` (converted to MIDI ticks); velocity = `round(127 × raw / 255)` |
| `rest` | Advances tick counter only |
| `setInstrument` | Program Change (program = sampleId) |
| `tempo` | MIDI tempo meta-event (µs/quarter from tempo byte formula) |
| `volume` + `mainVolume` | CC7 = `round(127 × chanVol / 255 × songVol)`, `songVol = ((param − $1E) & $FF) / 255`; re-emitted whenever either changes |
| `pan` | CC10 via the engine's pan curve (see below) |
| `tuning` | Pitch Bend (centered at 8192, ±2 semitone range) |
| `vibrato` / `vibratoOff` | CC1 (modulation) |
| `echo` / `echoOff` | CC91 (reverb send) on **every channel whose bit is set in the `$F5` voice mask** (level = average of the two EVOL values); 0 on the other channels |

#### MIDI file structure

```
Format 1 (multi-track)
├── Track 0: Conductor (tempo events, time signature)
├── Track 1: Channel 1 (notes, controls, programs, pitch bends)
├── Track 2: Channel 2
│   ...
└── Track N: Channel N (up to 8 channels)
```

#### Pitch bend configuration

RPN 0,0 messages are emitted at the start of each track that uses pitch bends:
```
CC 101 = 0    (RPN MSB)
CC 100 = 0    (RPN LSB)
CC 6 = 2      (Data Entry MSB: ±2 semitones)
CC 38 = 0     (Data Entry LSB: 0 cents)
```

This sets the pitch bend sensitivity to ±2 semitones, matching the IoG N-SPC tuning range.

---

## Level and Pan Mapping

### Volume law

The DSP voice volume is the product of tremolo, song volume, velocity and channel volume — each normalised to 0..1 — **squared once** by the voice-volume stage:

```
voiceVol ∝ (trem × songVol × velocity × chanVol)²
```

General MIDI / SF2 synthesisers apply the same shape: `amplitude ∝ (vel/127)² × (CC7/127)²`. A **linear** mapping of each factor therefore reproduces the SNES balance exactly:

```
MIDI velocity = round(127 × rawVelocity / 255)           (min 1)
CC7           = round(127 × chanVol / 255 × songVol)     songVol = ((E5 param − $1E) & $FF) / 255
```

> Older revisions applied a square-root to velocity and a logarithmic inversion to CC7 (assuming the synth's curves were not already squared). Both double-compensated and distorted the relative loudness of channels.

### Pan

The engine computes `VOLL = PAN_CURVE[pan]`, `VOLR = PAN_CURVE[20 − pan]` with

```
PAN_CURVE = 0 1 3 7 13 21 30 41 52 66 81 94 103 110 115 119 122 124 125 126 127
```

so **pan 0 is hard RIGHT, pan 20 hard LEFT** (the opposite of MIDI CC10). `nspcPanToMidi` inverts the two gains through the equal-power law: `CC10 = round(127 × (2/π) × atan2(VOLR, VOLL))`. Bits 6/7 of the raw pan byte (phase inversion) are ignored.

### Echo

`$F5 mask, evolL, evolR` enables echo on the voices in `mask` (EON) and sets EVOL; `$F6` switches it off; `$F7 delay, feedback, fir` configures the buffer. The mapper emits CC91 per channel from the mask and EVOL. Delay, feedback and the FIR filter have no MIDI equivalent.

---

## File Inventory

### Source files (`gaia-core/src/audio/`)

| File | Purpose |
|------|---------|
| `constants.ts` | Sample table, frequency table, ARAM addresses, conversion functions |
| `types.ts` | TypeScript type definitions for all audio structures |
| `parse/bgm-parser.ts` | BGM binary → `BgmFile` blocks |
| `parse/part-decoder.ts` | `BgmFile` → `DecodedBgm` (interprets blocks) |
| `parse/nspc-disassembler.ts` | Sequence data → `NspcEvent[]` (byte stream decoder) |
| `parse/sfx-parser.ts` | SFX file loading and instrument slot mapping |
| `brr/decode.ts` | BRR → PCM decoder, WAV writer |
| `sf2/writer.ts` | SF2 SoundFont builder (samples + instruments + ADSR) |
| `midi/mapper.ts` | `DecodedBgm` → `MidiTrackData[]` (event conversion) |
| `midi/tempo.ts` | Tempo byte ↔ microseconds conversion |
| `midi/writer.ts` | `MidiTrackData[]` → `.mid` file (Standard MIDI File writer) |

### Generated output (`gaia-iog-baserom/temp/audio/`)

| Path | Contents |
|------|----------|
| `temp/audio/iog-instruments.sf2` | SoundFont with all 60 IoG instruments |
| `temp/audio/samples/*.wav` | Raw 32 kHz BRR-decoded WAV files (1:1 round-trip capable) |
| `temp/audio/midi/*.mid` | MIDI files for all 30 BGM tracks |

### Export script

`gaia-iog-baserom/export-audio.mjs` — Automated pipeline that:
1. Builds the SF2 from `extracted/sfx/*.sfx`
2. Exports WAV samples
3. Converts all `extracted/music/*.bgm` to MIDI
