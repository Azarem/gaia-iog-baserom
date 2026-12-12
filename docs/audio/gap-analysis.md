# IoG Audio Pipeline — Gap Analysis

_What the BGM → MIDI + SF2 conversion models, what it approximates, and what is still missing. Verified against an engine-faithful re-implementation of the SPC700 sequencer (note counts and per-channel tick totals match the converter for every song)._

**Last updated:** December 2026

---

## Coverage Summary

| Category | Status | Notes |
|----------|--------|-------|
| BGM file parsing | ✅ Complete | All 30 BGM files parse |
| Phrase list | ✅ Complete | Pattern words, `$00nn` repeat commands (`nn + 1` passes), `$00FF` endless loop, `$0000` end. One-shot songs play once |
| Pattern end | ✅ Complete | A pattern ends when the **first** active channel reaches `$00`; longer channels are cut |
| Notes / rests / percussion | ✅ Complete | Percussion (`$CA`–`$DF`) = instrument `byte − $CA + $FA base`, note `$A4` |
| Ties (`$C8`) | ✅ Complete | Key-off from the last segment; orphan ties act as rests |
| DV byte | ✅ Complete | Any byte `< $80` after a duration is consumed (including `$00`) |
| Gate / articulation | ✅ Complete | `min(max(1,(dur×gate)>>8), dur−2)` per segment, none before a tie |
| Instrument switching (`$E0`) | ✅ Complete | |
| Pitch | ✅ Complete | Freq table, octave shift, instrument pitch; rootKey/fineTune verified |
| Tempo (`$E7`) | ✅ Complete | `µs/quarter = 12,288,000 / tempoByte` |
| Velocity | ✅ Complete | Linear (`round(127 × raw / 255)`) |
| Channel volume (`$ED`) + song volume (`$E5`) | ✅ Complete | One CC7 stream per channel: `127 × chanVol/255 × (param−$1E)/255`, song volume applied to all channels |
| Pan (`$E1`) | ✅ Complete | Engine curve (0 = right), equal-power CC10 |
| Fine tune (`$F4`) | ✅ Complete | Pitch bend ±2 semitones |
| Transposes (`$E9` global, `$EA` per channel) | ✅ Complete | Additive; global shared by all channels; persist across patterns and intro → loop |
| Echo (`$F5`/`$F6`) | ⚠️ Partial | CC91 per channel from the voice mask and EVOL; off sets 0. Delay/feedback/FIR (`$F7`) are not modelled |
| ADSR envelopes (SF2) | ✅ Complete | Sample-exact DSP simulation → attack, decay/sustain, `initialAttenuation`, release |
| Vibrato (`$E3`/`$E4`) | ⚠️ Partial | CC1 depth only; no delay/rate |
| Channel volume slide (`$EE`) | ❌ Not modelled | **224 uses** — fades and swells are missing |
| Tempo slide (`$E8`) | ❌ Not modelled | 19 uses |
| Pan slide (`$E2`) | ❌ Not modelled | 16 uses |
| Song volume slide (`$E6`) | ❌ Not modelled | 2 uses |
| Pitch envelope (`$F1`/`$F2`/`$F3`) | ❌ Not modelled | `$F1` 1 use, `$F2` 19, `$F3` 16 |
| Tremolo (`$EB`/`$EC`), vibrato fade (`$F0`), `$F9` pitch slide, `$F8` echo slide, `$FF` set ADSR | — | Not used by any music track |
| `$EF` call subroutine | — | Unused in all 30 songs (disassembler skips its 3 parameters) |
| `$FB`–`$FE` | ✅ N/A | Invalid handlers, unused |
| WAV round-trip | ✅ Complete | 32 kHz BRR decode, no resampling |

Counts come from running the active sequence of every song through the engine-faithful sequencer.

---

## Corrections to earlier analyses

The first conversion pass produced MIDI whose instruments and balance did not match the game. These were the causes (all fixed):

| Area | Earlier behaviour | Engine behaviour |
|------|-------------------|------------------|
| SF2 envelopes | Generators 33/35/36 (`delayVolEnv`, `holdVolEnv`, and decay mistaken for sustain) with wrong rate tables — notes sustained at full level forever | Attack 34, decay 36, sustain 37, release 38 (+ `initialAttenuation` 48) derived from the simulated DSP envelope |
| Velocity | √ compensation | Linear (the synth's square law already matches the DSP's squared voice volume) |
| CC7 | Logarithmic inversion | Linear; song volume (`$E5`) applied to every channel |
| Pan | `value/20 × 127` (left/right swapped, linear) | `VOLL = Curve[p]`, `VOLR = Curve[20−p]` (0 = right), equal-power CC10 |
| `$E5` | Treated as channel CC7 on one channel | Song-wide volume factor `(param − $1E)/255` |
| `$F5` | `enabled` flag, one channel's CC91 | Voice bitmask → CC91 on every selected channel, EVOL L/R |
| `$E9` / `$EA` | One shared variable | Separate global (`$50`) and per-channel (`$02F0+X`) transposes, added |
| Ties | `gate += segment gate`, tie after a rest dropped its duration | Key-off from the last segment; orphan tie = rest |
| Phrase list | `$00FF` only; repeat commands read as pattern addresses | Full interpreter (see [spc-engine.md](spc-engine.md)); jingles play once |
| Pattern end | Shorter channels padded to the longest | Pattern ends with the first channel |
| Percussion | Mapped to GM drum notes on channel 10 | Normal instrument + note `$A4` |
| Parameter counts | Several opcodes consumed the wrong number of bytes | Counts from the engine table at `$0B89` (`$EB` 3, `$EC` 0, `$EF` 3, `$F1`/`$F2` 3, `$F6` 0, `$F8`/`$F9` 3) |

---

## Known limitations

- **Echo hardware**: the SNES echo is an ARAM delay line with an 8-tap FIR; MIDI only has a reverb send (CC91), so delay time, feedback and filter are lost.
- **Fade commands** (`$EE`, `$E2`, `$E6`, `$E8`) are consumed but the intermediate values are not generated. `$EE` is the most audible gap.
- **Pitch envelopes** (`$F1`–`$F3`) produce no glide.
- **ADSR approximation**: SF2 cannot continue fading after the sustain level, so instruments with a non-zero sustain rate use a single fitted decay line (see [midi-sf2-pipeline.md](midi-sf2-pipeline.md)). The DSP release is linear and ≈ 8 ms; SF2 releases are dB-linear (≈ 10 ms used).
- **Monophonic channels**: SNES voices are monophonic, MIDI is polyphonic; note-off-before-note-on ordering at equal ticks approximates this.
- **Loop**: the MIDI contains the intro and one pass of the loop body.
- **Driver init script** (ARAM `$1200` in `restart`-layout files) is not interpreted; `bgm_restart` decodes to silence.
- **Reverb quality**: CC91 uses the synth's own reverb.

---

## Priority recommendations

1. **`$EE` channel volume slides** (224 uses): generate intermediate CC7 events over the fade time (`time` ticks from the current to the target volume).
2. **`$E8` tempo slides, `$E2` pan slides, `$E6` song volume slides**: same technique.
3. **Pitch envelopes** `$F1`/`$F2`: pitch-bend ramps.
4. **Vibrato delay/rate**.
5. **Echo parameters** `$F7`: map delay/feedback onto CC91 level and reverb parameters if a target synth supports it.

---

## Document inventory

| Document | Path | Status |
|----------|------|--------|
| SPC Engine Reference | `docs/audio/spc-engine.md` | ✅ Current |
| MIDI+SF2 Pipeline | `docs/audio/midi-sf2-pipeline.md` | ✅ Current |
| Sample Catalog | `docs/audio/sample-catalog.md` | ✅ Complete |
| BGM Track Listing | `docs/audio/bgm-track-listing.md` | ✅ Complete |
| SPC700 Full Disassembly | `docs/audio/spc-disassembly.md` | ✅ Available |
| Gap Analysis (this file) | `docs/audio/gap-analysis.md` | ✅ Current |
| SPC Transfer Protocol | `docs/code/bank02/spc-transfer.md` | ✅ Complete |
| COP Audio Family | `docs/cop/families/audio.md` | ✅ Complete |

## Source file inventory

| File | Path | Description |
|------|------|-------------|
| constants.ts | `gaia-core/src/audio/constants.ts` | Freq table, sample table, ARAM addrs, DSP rate periods, pan curve |
| types.ts | `gaia-core/src/audio/types.ts` | All type definitions |
| nspc-disassembler.ts | `gaia-core/src/audio/parse/nspc-disassembler.ts` | Phrase-list interpreter and N-SPC sequence decoder |
| bgm-parser.ts | `gaia-core/src/audio/parse/bgm-parser.ts` | BGM file parser |
| part-decoder.ts | `gaia-core/src/audio/parse/part-decoder.ts` | Block interpreter |
| sfx-parser.ts | `gaia-core/src/audio/parse/sfx-parser.ts` | SFX/instrument mapping |
| decode.ts | `gaia-core/src/audio/brr/decode.ts` | BRR → PCM decoder |
| writer.ts (sf2) | `gaia-core/src/audio/sf2/writer.ts` | SF2 SoundFont builder and ADSR → SF2 conversion |
| mapper.ts | `gaia-core/src/audio/midi/mapper.ts` | Event → MIDI mapper |
| tempo.ts | `gaia-core/src/audio/midi/tempo.ts` | Tempo conversion |
| writer.ts (midi) | `gaia-core/src/audio/midi/writer.ts` | MIDI file writer |
| disasm-spc700.mjs | `gaia-iog-baserom/scripts/disasm-spc700.mjs` | SPC700 disassembler script |
| export-audio.mjs | `gaia-iog-baserom/export-audio.mjs` | Full export pipeline script |
