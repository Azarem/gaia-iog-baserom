# Illusion of Gaia — Complete WRAM Memory Map

> Comprehensive reference for all WRAM addresses (`$7E:0000`–`$7F:FFFF`) used by
> Illusion of Gaia (US ROM). Compiled from extracted ASM analysis, engine
> documentation, `db-us/names/bankNN.json`, `us/blocks.json`, live `.asm` files, and
> cross-validated against the
> [DataCrystal RAM map](https://datacrystal.tcrf.net/wiki/Illusion_of_Gaia/RAM_map)
> and [DataCrystal Notes](https://datacrystal.tcrf.net/wiki/Illusion_of_Gaia/Notes).
>
> **Excludes:** SNES hardware MMIO registers (`$2100`–`$21FF`, `$4200`–`$43FF`)
> which are documented in `gaia-core/snes/vectors.json` and standard SNES references.

---

## Table of Contents

1. [Memory Layout Overview](#1-memory-layout-overview)
2. [Bank $7E: Low WRAM ($0000–$1FFF)](#2-bank-7e-low-wram-00001fff)
   - [Direct Page / System Variables ($0000–$00FF)](#21-direct-page--system-variables-000000ff)
   - [SRAM Region ($0100–$01FF)](#22-sram-region-010001ff)
   - [System State ($0200–$06FF)](#23-system-state-020006ff)
   - [DMA / Tilemap Scratch ($0800–$0901)](#24-dma--tilemap-scratch-080009ff)
   - [Tile Query / Graphics Cache ($0902–$09A1)](#25-tile-query--graphics-cache-090209a1)
   - [Player State ($09A2–$09FF)](#26-player-state-09a209ff)
   - [Event & WRAM Flags ($0A00–$0AA3)](#27-event--wram-flags-0a000aa3)
   - [Player Stats / Inventory ($0AA0–$0B3F)](#28-player-stats--inventory-0aa00b3f)
   - [Input Remapping ($0DA0–$0DC0)](#29-input-remapping-0da00dc0)
   - [Actor Pool ($0DBC–$0FFF)](#210-actor-pool-0dbc0fff)
   - [Actor Direct-Page Slots ($1000–$1FFF)](#211-actor-direct-page-slots-10001fff)
3. [Bank $7E: High WRAM ($2000–$FFFF)](#3-bank-7e-high-wram-2000ffff)
4. [Bank $7F: Extended WRAM ($7F:0000–$7F:FFFF)](#4-bank-7f-extended-wram-7f00007fffff)
   - [Actor Extended Fields ($7F:0000–$7F:002F per slot)](#41-actor-extended-fields-7f00007f002f-per-slot)
   - [CGRAM / Palette Buffer ($7F:0A00–$7F:0C02)](#42-cgram--palette-buffer-7f0a007f0c02)
   - [Adhoc DMA Parameters ($7F:0C03–$7F:0C09)](#43-adhoc-dma-parameters-7f0c037f0c09)
   - [Actor Callback Tables ($7F:1000–$7F:101F per slot)](#44-actor-callback-tables-7f10007f101f-per-slot)
   - [Actor Loop State ($7F:2100–$7F:2103 per slot)](#45-actor-loop-state-7f21007f2103-per-slot)
   - [OAM Compose Buffer ($7F:3100–$7F:340F)](#46-oam-compose-buffer-7f31007f340f)
   - [Inventory Backup ($7F:3490–$7F:38B4)](#47-inventory-backup-7f34907f38b4)
   - [VRAM Cache Ring Buffer ($7F:4000–$7F:6FFF)](#48-vram-cache-ring-buffer-7f40007f6fff)
   - [Decompression / Tile Staging ($7F:7000–$7F:9FFF)](#49-decompression--tile-staging-7f70007f9fff)
   - [Collision Layer ($7F:C000–$7F:DFFF)](#410-collision-layer-7fc0007fdfff)
   - [Inventory State Backup ($7F:E000–$7F:FFFF)](#411-inventory-state-backup-7fe0007fffff)
5. [DataCrystal Cross-Reference & Validation](#5-datacrystal-cross-reference--validation)
6. [Sources](#6-sources)

---

## 1. Memory Layout Overview

The SNES maps WRAM as two 64 KB banks:
- **Bank `$7E`** (`$7E:0000`–`$7E:FFFF`) — mirrored at `$0000`–`$1FFF` in banks `$00`–`$3F` and `$80`–`$BF`
- **Bank `$7F`** (`$7F:0000`–`$7F:FFFF`) — only accessible via long addressing or DMA

IOG sets `DBR = $81` on entry to all game code, so absolute addressing (`LDA $xxxx`) accesses bank `$81` which mirrors low WRAM `$0000`–`$1FFF`. Addresses `$2000`+ in bank `$7E` require explicit long addressing (`LDA $7Exxxx`).

```
Bank $7E
$0000 ┌───────────────────────────────────────────────────────────┐
      │ Direct Page / System Variables                            │ 256 B
$0100 ├───────────────────────────────────────────────────────────┤
      │ Stack / SRAM region                                       │ 256 B
$0200 ├───────────────────────────────────────────────────────────┤
      │ System state: timers, flags, scroll, audio, scene         │ ~1.3 KB
$0800 ├───────────────────────────────────────────────────────────┤
      │ DMA parameters, tile query, graphics cache, player state  │ ~1.8 KB
$1000 ├───────────────────────────────────────────────────────────┤
      │ Actor direct-page slots ($30 bytes × 84 actors)           │ 4 KB
$2000 ├───────────────────────────────────────────────────────────┤
      │ MapLayer metatile mappings (RAM→VRAM map)                 │ 2 KB
$2800 ├───────────────────────────────────────────────────────────┤
      │ EffectLayer metatile mappings (RAM→VRAM map)              │ 2 KB
$3000 ├───────────────────────────────────────────────────────────┤
      │ Thinker pool addresses                                    │ ~34 B
$3100 ├───────────────────────────────────────────────────────────┤
      │ BG tilemap RAM→VRAM staging area                          │ ~784 B
$4000 ├───────────────────────────────────────────────────────────┤
      │ Decompressed tilesets / sprite data                       │ 12 KB
$7000 ├───────────────────────────────────────────────────────────┤
      │ Sprite/BG tile staging → VRAM (freed after load)          │ 12 KB
      │ Also: HDMA tables for some actors                         │
$A000 ├───────────────────────────────────────────────────────────┤
      │ MapLayer tilemap ($B000+ = Mode 7 tilemap)                │ 8 KB
$C000 ├───────────────────────────────────────────────────────────┤
      │ EffectLayer tilemap + Mode 7 tilemap                      │ 8 KB
$E000 ├───────────────────────────────────────────────────────────┤
      │ Mode 7 tilemap / scratch                                  │ 4 KB
$F000 ├───────────────────────────────────────────────────────────┤
      │ Thinker extended data ($10-byte chunks)                   │ 4 KB
$FFFF └───────────────────────────────────────────────────────────┘

Bank $7F
$0000 ┌───────────────────────────────────────────────────────────┐
      │ Actor extended fields ($30 per slot)                      │ ~3 KB
$0A00 ├───────────────────────────────────────────────────────────┤
      │ CGRAM palette buffer (512 B) + backdrop colors (3 B)      │ 515 B
$0C03 ├───────────────────────────────────────────────────────────┤
      │ Adhoc DMA parameters                                      │ 8 B
$0F00 ├───────────────────────────────────────────────────────────┤
      │ Thinker data table ($10-byte chunks)                      │ 256 B
$1000 ├───────────────────────────────────────────────────────────┤
      │ Actor callback tables ($20 per slot)                      │ ~2 KB
$2100 ├───────────────────────────────────────────────────────────┤
      │ Actor loop state (actor-type entries)                     │ ~256 B
$3100 ├───────────────────────────────────────────────────────────┤
      │ Manual OAM compose buffer                                 │ ~784 B
$3490 ├───────────────────────────────────────────────────────────┤
      │ Inventory state backup area                               │ ~1 KB
$4000 ├───────────────────────────────────────────────────────────┤
      │ VRAM cache ring buffer (4 × $2000 slots)                  │ 32 KB
$C000 ├───────────────────────────────────────────────────────────┤
      │ CollisionLayer tilemap (dynamic collision overlay)        │ 8 KB
$E000 ├───────────────────────────────────────────────────────────┤
      │ Inventory backup of $7E:1000–$7E:1FFF                    │ 4 KB
$F000 ├───────────────────────────────────────────────────────────┤
      │ Inventory backup of $7E:0xxx (partial)                    │ 4 KB
$FFFF └───────────────────────────────────────────────────────────┘
```

---

## 2. Bank $7E: Low WRAM ($0000–$1FFF)

Low WRAM is directly accessible via absolute addressing when `DBR = $81` (mirror of `$7E:0000`–`$7E:1FFF`).

### 2.1 Direct Page / System Variables ($0000–$00FF)

When a COP handler or game code sets `TCD #$0000`, offsets `$00`–`$FF` access these global variables. When `TCD` points to an actor slot (`$1000`+), these same offsets become actor-local — see [§2.11](#211-actor-direct-page-slots-10001fff).

| Address | Size | Name | Description | Primary Users |
|---------|------|------|-------------|---------------|
| `$0000`–`$0004` | 5 | Scratch | Map cell index, alignment offset, tile scratch | Movement physics, collision |
| `$0036` | 2 | `frameCounter` | Parity counter — incremented each NMI; used for timing, sine HDMA double-buffer select, HUD flash timing | `NmiHandler`, `UpdateHUD`, sine HDMA thinkers |
| `$003A`–`$003D` | 4 | `sceneMetaPtr` | Long pointer to scene metadata table (hardcoded `$8D8000`) | `InitSystemVariables`, scene loading |
| `$004E`–`$0051` | 4 | `actorPoolPtr` | Long pointer to next free RAM address for new actors | `ActorPoolAllocator`, `ReturnActorSlot` |
| `$0052`–`$0055` | 4 | `thinkerPoolPtr` | Long pointer to next free RAM address for new thinkers | `KillThinker` COP, thinker allocation |
| `$0056`–`$0057` | 2 | `actorListFirst` | Base address of first actor in doubly-linked list | `AllocateActorBefore`, `UnlinkActor` |
| `$0058`–`$0059` | 2 | `actorListLast` | Base address of last actor in actor list | `AllocateActorAfter`, `UnlinkActor` |
| `$005A`–`$005B` | 2 | `thinkerListFirst` | Base address of first thinker in thinker list | `KillThinker` |
| `$005C`–`$005D` | 2 | `thinkerListLast` | Base address of last thinker in thinker list | `AllocateSpecialActor` |
| `$005E`–`$0062` | 5 | Joypad state defaults | Initialized to `$0000/$0081/$0000` at cold start | `InitSystemVariables` |
| `$0066`–`$0067` | 2 | `hdmaEnableMask` | Bitwise flags: HDMA channels queued for enable; written to `$HDMAEN` during NMI | `NmiHandler`, HDMA COPs, `ResetHdmaState` |
| `$0080`–`$0082` | 3 | `collisionLayerBase` | Base RAM address of CollisionLayer (hardcoded `$7FC000`) | Collision routines, `MarkCollisionRect` |
| `$00AC`–`$00AE` | 3 | `dmaSourceAddr` | DMA source address (16-bit) + bank byte | `ExecuteVramDma`, `AdhocVramDma` COP |
| `$00B0` | 2 | `vramDestAddr` | VRAM destination word address | `ExecuteVramDma` |
| `$00B2` | 2 | `dmaTransferSize` | DMA transfer size in bytes (0 = skip) | `ExecuteVramDma` |
| `$00BE`–`$00C0` | 4 | Saved scroll values | Written during Mode 7 VBlank upload (`$BE → $CE`, `$C0 → $D0`) | `VBlankWaitAndJoypad` |
| `$00C2`–`$00CD` | 12 | Mode 7 matrix params | M7A/M7B/M7C/M7D/M7X/M7Y parameters uploaded during VBlank when `$06EF` bit `$08` is set | `VBlankWaitAndJoypad` |
| `$00D8` | 2 | `oamWriteOffset` | Current OAM buffer write index; sentinel written at `$7F3100 + $00D8` | Main loop, frame updates |
| `$00E4` | 2 | `actorLimitThreshold` | Actor limit for `HaltIfActorLimitHit` COP | Actor management |
| `$00EA` | 1 | `activeAbilityGfx` | Active special ability type for graphics reload | Player character, attack system |

> **ASM example** — Frame counter increment in NMI (`system_core.asm`):
> ```asm
> INC $0036           ; 16-bit parity counter
> ```

### 2.2 SRAM Region ($0100–$01FF)

| Address | Size | Name | Description | Primary Users |
|---------|------|------|-------------|---------------|
| `$0100` | 1 | `sramMagicByte` (name from the disassembly; **not** a save marker) | `SystemInit` reads it once per boot and compares with `$83`, but both outcomes leave `Y = 0` and the boot is identical. `InitSystemVariables` skips the stack page, so a cold boot leaves power-on RAM here (Mesen2 randomizes it: 204, 208, 114, 29, ... seen) and a reset keeps whatever the game left. The only writer in `extracted/` is `dialog_string_scanner` (scratch: hit offset + 1). Measured with `$83`, `$00`, `$5A`, 150 and random values: every frame of the boot and the scene sequence is identical (Mesen2 C3, `mesen2-c-series-summary.md`) | `SystemInit` (read, no effect) |
| `$0101`–`$01FF` | 255 | CPU stack | Hardware stack (`SP` initialized to `$01FF` at reset) | All code |

### 2.3 System State ($0200–$06FF)

#### Flags, Counters & Scene State

| Address | Size | Name | Description | Primary Users |
|---------|------|------|-------------|---------------|
| `$0402` | 2 | (init `$548B`) | System flag initialized at cold start | `InitSystemVariables` |
| `$0406` | 2 | (init `$60AB`) | System flag initialized at cold start | `InitSystemVariables` |
| `$0408` | 2 | `extVelocityX` | External velocity accumulator X (knockback, conveyors) | Player movement, hit stagger |
| `$040A` | 2 | `extVelocityY` | External velocity accumulator Y | Player movement, hit stagger |
| `$040C` | 2 | `walkRunWindowTimer` | Decremented each frame while ≥ 0; `$FFFF` = closed. Moving while > 0 allows run speed (+3). Set to 13 by `SetAutoWalkTimer` on D-pad walk entry | `UpdateFrameCounters`, `Walk*` pieces |
| `$040E` | 2 | `globalFrameTimer` | Incremented each frame; saturates at `$0100` | `UpdateFrameCounters` |
| `$040F`–`$041E` | 16 | `rngState` | Random number generator state bytes | `RngByte` COP handler |
| `$0420` | 2 | `rngModuloResult` | Last `RngMod` COP result | `RngMod` COP |
| `$0422`–`$0621` | 512 | OAM table source | OAM sprite table uploaded to PPU via DMA. Also target of the unused `OamFillE0_unused` | `UploadOamTable`, DMA |
| `$0642` | 2 | `sceneNext` | Scene ID to transition to (written by warp triggers) | Scene loading, `SystemInit` |
| `$0644` | 2 | `sceneCurrent` | Currently loaded scene ID | Scene engine, warps, inventory overlay |
| `$0648` | 2 | `gfxCacheIdxA` | Graphics cache slot index A (init `$0404`) | Scene graphics cache |
| `$064A` | 2 | `gfxCacheIdxB` | Graphics cache slot index B (init `$0001`) | Scene graphics cache |
| `$0654` | 2 | `worldReadyFlag` | World initialization status; gates dialogue when `≠ $000F` | `SystemInit`, dialogue engine |

#### Input System

| Address | Size | Name | Description | Primary Users |
|---------|------|------|-------------|---------------|
| `$0656` | 2 | `joypadCurrent` | Current-frame filtered joypad bits (after remapping + auto-repeat) | Button COPs, `global_ambient_dispatcher`, all input checks |
| `$0658` | 2 | `joypadHeld` | Held-button auto-repeat mask; bits cleared after 12 frames | `VBlankWaitAndJoypad` |
| `$065A` | 2 | `joypadMaskStd` | Standard joypad suppression mask — `TRB $0656` each frame | Overlay, dialogue, music wait |
| `$065C` | 2 | `joypadMaskInv` | Inverted joypad mask for auto-repeat logic | Overlay, `VBlankWaitAndJoypad` |
| `$065E` | 2 | `joypadRemapped` | Remapped button accumulator (scratch during `VBlankWaitAndJoypad`) | `VBlankWaitAndJoypad` |
| `$0660` | 2 | `joypadRaw` | Raw hardware joypad state from `$JOY1L` — sampled in NMI | `NmiHandler`, `VBlankWaitAndJoypad` |
| `$0662` | 2 | `joypadRepeatCounter` | Auto-repeat frame counter (threshold `$000C` = 12 frames) | `VBlankWaitAndJoypad` |

> **ASM example** — Joypad read in NMI (`system_core.asm`):
> ```asm
> LDA $JOY1L          ; hardware auto-read result
> STA $0660           ; → raw joypad state
> ```

#### Graphics Loading Parameters

| Address | Size | Name | Description | Primary Users |
|---------|------|------|-------------|---------------|
| `$0664` | 2 | `gfxSrcStart` | Start of the source window of the current scene command, as a byte offset (the operand is scaled by the command: palette ×2, graphics ×`$200`, metatile sets ×`$40`) | Scene script commands |
| `$0666` | 2 | `gfxSrcEnd` | End of that window; transfer size = end − start (`SceneCmd_LoadCharTiles` stores the byte size here) | Scene script commands |
| `$0668` | 2 | `gfxDestPage` | Destination operand: VRAM page (word address >> 8) for the graphics commands; scaled destination offset for the palette (`$04`) and metatile-set (`$05`) commands | Scene script commands |
| `$066A` | 2 | `gfxLayerFlags` | Flag word: bit 0 = layer 0, bit 1 = layer 1 for the metatile-set and layer-map commands (a source-cache hit clears the bit); VRAM target flags for `SceneCmd_LoadCharTiles` | Scene script commands |

#### Camera & Scroll System

| Address | Size | Name | Description | Primary Users |
|---------|------|------|-------------|---------------|
| `$068A`–`$068D` | 4 | `bg1ScrollHv` | BG1 horizontal (H) and vertical (V) scroll positions (16-bit each) | `UploadScrollRegisters`, `WriteBgScroll`, `CameraSmoothScroll` |
| `$068E`–`$068F` | 2 | `mapScrollVv` | BG1 vertical scroll (written to `BG1VOFS` by `UploadScrollRegisters`; extended via `$06CA` overrides) | `UploadScrollRegisters`, `camera_scroll_controller` |
| `$0690` | 2 | `savedCameraDelta` | Saved camera delta for `ScrollCameraInit` | `ScrollCameraInit` |
| `$0692` | 2 | `mapBoundsX` | Map width in pixels | Camera bounds clamping |
| `$0693` | 1 | `mapRowStrideL0` | Map row width in columns (layer 0) — byte stride for index math | `AdvanceMapY`, collision iterators, `map_coords.asm` |
| `$0695` | 1 | `mapRowStrideL1` | Map row width for layer 1 | Dual-layer tilemap routines |
| `$0696` | 2 | `mapBoundsY` | Map height in pixels | Camera bounds clamping |
| `$069A` | 2 | `mapDataSizeL0` | Number of map data bytes of layer 0 = (`mapBoundsX` / 16) × (`mapBoundsY` / 16) = `$0693` × `$0697` × 256; the wrap modulus of `WrapMapIndex`. Equal in all 228 scenes read | Camera tilemap |
| `$069C` | 2 | `mapDataSizeL1` | Same for layer 1 (`$0695` × `$0699` × 256, equal in all 228 scenes; 77 scenes hold the same value as `$069A`) | Camera tilemap |
| `$069E`–`$06A1` | 4 | `mapTilemapBases` | MapLayer/EffectLayer base RAM addresses in bank `$7E` (hardcoded `$A000`, `$C000`) | Scene loading, tilemap DMA |
| `$06AE`–`$06BD` | 16 | VRAM layout addresses | Hardcoded RAM addresses of RAM→VRAM mapping and staging tables | Tile strip DMA, camera tilemap |
| `$06BA`–`$06BC` | 3 | VRAM nametable bases | VRAM nametable base address for queued tile writes | Dirty-strip DMA system |
| `$06BE` | 2 | `cameraTargetX` | Camera target X (`playerXPos − $80` centres the player in the 256-pixel-wide view; no separate dead zone) | Camera pan COPs, `ComputeScrollDeltas`, `camera_scroll_controller` |
| `$06C0` | 2 | `cameraDeltaX` | Per-frame camera scroll delta X | Scroll actors, forced walks |
| `$06C2` | 2 | `cameraTargetY` | Camera target Y position | Camera pan COPs, `ComputeScrollDeltas` |
| `$06C4` | 2 | `cameraDeltaY` | Per-frame camera scroll delta Y | Scroll actors, `ScrollCameraVertical` |
| `$06C6`–`$06C7` | 2 | `scrollOverrideH` | Override horizontal scroll value + flag (bit 15 = active) | `WriteBgScroll`, camera pan COPs |
| `$06C8` | 2 | `forcedScrollOverride` | Forced scroll override value | `ScrollCameraInit`, `Layer1DriftUnbounded` |
| `$06CA`–`$06CB` | 2 | `scrollOverrideV` | Override vertical scroll value + flag | `WriteBgScroll`, camera pan COPs |
| `$06CE` | 2 | `scrollDeltaXClamped` | Per-frame scroll delta X (clamped ±16 px) | `CameraSmoothScroll` |
| `$06D2` | 2 | `scrollDeltaYClamped` | Per-frame scroll delta Y (clamped ±16 px) | `CameraSmoothScroll` |
| `$06D6` | 2 | `cameraOffsetX` | Left edge of active map window (min scroll X) | `camera_scroll_controller` |
| `$06D8` | 2 | `cameraOffsetY` | Top edge of active map window (min scroll Y) | `camera_scroll_controller` |
| `$06DA` | 2 | `cameraBoundsX` | Right edge of active map window (max scroll X) | `camera_scroll_controller` |
| `$06DE` | 2 | `cameraLowerYBound` | Camera lower Y boundary for collision probes | `TileCollisionQuery` |
| `$06E0` | 2 | `scrollStepTableBase` | Base address for scroll step lookup table | `CameraScrollStepLookup`, forced walks |
| `$06E2` | 2 | `scrollStepIndex` | Current index into scroll step table | `CameraScrollStepLookup` |
| `$06E4` | 2 | `effectDeltaX` | Scroll delta X fed to visual effect pipeline | `camera_scroll_controller` → `Layer1DriftUnbounded` |
| `$06E6` | 2 | `effectDeltaY` | Scroll delta Y fed to visual effect pipeline | `camera_scroll_controller` → `Layer1DriftWrapped` |
| `$06EE` | 1 | `layerPriorityFlag` | Layer draw priority (sign = BG2 first); bit `$0200` = freeze camera | `UploadScrollRegisters`, `camera_scroll_controller` |
| `$06EF` | 1 | `scrollModeFlags` | Bit 3 = locked scroll mode; bit `$08` = Mode 7 active; bit `$01` = BG2 active | `UploadScrollRegisters`, `VBlankWaitAndJoypad` |

#### Audio System

| Address | Size | Name | Description | Primary Users |
|---------|------|------|-------------|---------------|
| `$06F2` | 2 | `musicParentActor` | The BGM id stored by the last scene-script `$11` (`music`) command; the name is a misnomer, it is not an actor ID. `StartMusic` / `FadeThenStartMusic` never update it, so it is not the track in use after a scripted music change. Also overwritten by `pyCD_jackal` (`$0F`) and the Memory Melody item (`$0E`). `MusicJingleActor` and `ChestOpeningActor` save it and reload it afterwards, so the restore plays the scene's id | `SpcMusicLoadCmd`, `pyCD_jackal`, `item_use_system` (writers); `MusicJingleActor`, `ChestOpeningActor` (readers) |
| `$06F6` | 2 | `musicRoomGroup` | Room group ID for music continuity; non-zero prevents re-triggering | Scene script `$11` command |
| `$06F8` | 2 | `sfxQueueCh1` | SFX channel 1 queue; low byte of the 16-bit word `NmiHandler` writes to `APUIO2`/`APUIO3` (`$2142`/`$2143`) on even frames (both bytes are then cleared; odd frames write 0 to both ports; `musicTransitionState` = `$FFFF` skips the write) | `PlaySoundCh1` COP, `NmiHandler` |
| `$06F9` | 1 | `sfxQueueCh2` | SFX channel 2 queue; high byte of the same word, sent on `APUIO3` (`$2143`) | `PlaySoundCh2` COP |
| `$06FA` | 2 | `musicTransitionState` | Active music track transition ID; `$FFFF` = idle. Non-zero triggers `UpdateFrame_Full` from NMI | `NmiHandler`, `MusicJingleActor` |

### 2.4 DMA / Tilemap Scratch ($0800–$0901)

| Address | Size | Name | Description | Primary Users |
|---------|------|------|-------------|---------------|
| `$0800` | 1 | `dmaSkipFlag` | Non-zero → skip tilemap DMA path in NMI | `NmiHandler` step 11 |

### 2.5 Tile Query / Graphics Cache ($0902–$09A1)

| Address | Size | Name | Description | Primary Users |
|---------|------|------|-------------|---------------|
| `$0902` | 2 | `tileQueryResult` | Tile query result / VRAM address from metatile helpers; `≠ 0` = query pending | `TileQueryGate`, `ResolveTileData` |
| `$0904`–`$090C` | 8 | `tileGraphicsEntries` | Tile graphics entries resolved by `ResolveTileData` | Tile/map helpers |
| `$0084`–`$008F` | 12 | VRAM content cache slots | 4 slots × 3 bytes (addr+bank) for tile-strip content caching | `GraphicsCacheLookup`, `GraphicsCacheStore` |
| `$0094` | 2 | `cacheRingIndex` | Round-robin slot index for VRAM cache ring buffer | `ComputeRingBufferAddr` |

### 2.6 Player State ($09A2–$09FF)

| Address | Size | Name | Description | Primary Users |
|---------|------|------|-------------|---------------|
| `$099F` | 2 | `sceneStateHelper` | Scene/state helper variable | `SystemInit` |
| `$09A2` | 2 | `playerXPos` | Player pixel X position (sprite-adjusted) | `camera_scroll_controller`, movement physics |
| `$09A4` | 2 | `playerYPos` | Player pixel Y position (sprite-adjusted) | `camera_scroll_controller`, movement physics |
| `$09AA` | 2 | `playerActor` | Player actor slot index (always `$1000`) | All player-referencing code |
| `$09AC` | 2 | `joypadInject` | Injected joypad override — non-zero replaces `$0656` and skips hardware read | `VBlankWaitAndJoypad` (forced-walk scripts) |
| `$09AE` | 2 | `playerFlags` | Player state bitmask (see below) | Player character, attack system, slope physics, camera |
| `$09AF` | 1 | `playerStateByte` | Player state high byte — bit `$08` = script/ability lock (`playerFlags` `$0800`; `SouthLedgeTile` sets it for a ledge jump); `$8F` = walking state | `IsPlayerSliderSpriteBank`, slider glide triggers |
| `$09B0` | 2 | `playerWallType` | Wall type for player animation gating | Player wall-gated animation COPs |
| `$09B2` | 2 | `playerSpeedEw` | East-West speed (written by slope physics, read by move controller) | `player_move_controller`, `slope_ramp_physics` |
| `$09B4` | 2 | `playerSpeedNs` | North-South speed | `player_move_controller`, `slope_ramp_physics` |
| `$09B6` | 2 | `slopeStepCounter` | Slope step counter — indexes into speed curve tables | `slope_ramp_physics` |
| `$09B8` | 2 | `decelStepCounter` | Deceleration step counter | `slope_ramp_physics` |
| `$09BA`–`$09BC` | 4 | `slopeCurvePtrs` | Pointers to slope speed delta tables (ascending/descending) | `slope_ramp_physics`, `SystemInit` |
| `$09C2` | 2 | `decelCurvePtr` | Pointer to flat-ground deceleration speed table | `slope_ramp_physics` |
| `$09C6` | 2 | `slopeFracAccum` | Slope fractional accumulator for sub-pixel Y correction | `slope_ramp_physics`, tile types `$03`/`$0C` |
| `$09C8` | 2 | `maxSpeedEw` | Maximum speed clamp for East-West movement | Movement physics |
| `$09CA` | 2 | `maxSpeedNs` | Maximum speed clamp for North-South movement | Movement physics |
| `$09E0` | 2 | `abilityDamageBonus` | Will's ability damage byte from `LoadAbilityDamageA` (Psycho Dash / Slider / Spin Dash level), or 1 during the lunge; added to player STR in `ApplyHitDamageToVictim`. Cleared by `UnlockPlayerAfterGlide` / idle. Formerly `climbStateData` | `attack_ability_system`, `combat_collision`, lunge |
| `$09E2` | 2 | `rangedDamageBonus` | Freedan's ability damage byte from `LoadAbilityDamageB` (Dark Friar / Aura Barrier / Earthquaker level); added in `ApplyHitDamageToVictim` only when the hitter is not the player actor (slot `$1000`). Formerly `climbStateData+2` | `attack_ability_system`, `combat_collision` |
| `$09E4`–`$09E6` | 4 | `enemyHpValues` | Enemy HP display values (current + max) for boss health bar | HUD enemy health display |
| `$09EA` | 2 | `enemyHpPending` | Non-zero triggers enemy health bar update in HUD | `UpdateHUD` |
| `$09EC` | 2 | `displayModeFlags` | Mostly one-shot **request bits** for the NMI (BG3 upload `$0001`, player tiles `$0008`, partial BG3 upload `$0010`/`$0020`, sine rebuild `$0040`) plus two mode bits (display filter `$0080`, dialogue `$2000`). The high byte is `hudDisableFlag`. Full table: [Display Mode Flags Reference](#display-mode-flags-reference-09ec) below | HUD, NMI, dialogue, sine precompute, chest/stat rewards, inventory |
| `$09ED` | 1 | `hudDisableFlag` | High byte of `displayModeFlags`. Bit 6 (`$40`, word bit 14 `$4000`) set → HUD off (`UpdateHUD` and `LoadHudTilemap` return at once: title, diary, boot logos, inventory overlay, credits). Bit 7 (`$80`, word bit 15 `$8000`) set → `Bg3TilemapVramDma` skips the BG3 upload every NMI (nothing in the ROM sets it) | `UpdateHUD`, `LoadHudTilemap`, `Bg3TilemapVramDma` |
| `$09F4` | 2 | `playerActorDp` | Player actor direct page base for camera reads | `camera_scroll_controller` |

#### Display Mode Flags Reference (`$09EC`)

`displayModeFlags` is a 16-bit word. Most bits are **request bits**: a main-thread routine sets one, the NMI (or the next frame loader) acts on it and clears it. Two bits are modes held for a while (bit 7, bit 13). The high byte is the separate byte `hudDisableFlag` (`$09ED`); its bits are word bits 8-15. Source: Mesen2 campaign C4 (ROM O, scenes `$FB` `$FC` `$FA` `$01` `$08` `$67` `$E8` `$0E` `$F7` `$FE`, ~9,000 frames; bits forced by hand where noted). Bits 1, 2 and 8-12 were not examined and are not listed. Offsets are decimal ROM offsets.

| Bit | Hex | Name | Set by | Cleared by | Read by | Effect (measured) |
|-----|-----|------|--------|-----------|---------|-------------------|
| 0 | `$0001` | full BG3 upload | many: `DialogStringRenderer` (6 sites + line 143), `RunBg3Script` (43148), `ExecuteSceneTransition` (252589), `LoadHudTilemap` (253700), `OpenInventoryScreen` (192143, as `$41`), `TabClearCursor` / `YesNoClearCursor`, `GlobalInputHandler` (PAUSE close, 229558), `radar_map_screen`, `MenuSelectionHandler`, title / diary / credits (as `$4001`) | `Bg3TilemapVramDma` (`TRB #$31`, 176262) | `Bg3TilemapVramDma` (176184) | In the **first NMI after the request**: `$0800` bytes from `$7F:0200` (`bg3TilemapBuffer`) to VRAM word `$7800` (BG3 tilemap). Once per request: an idle diary scene (bit 0 clear, 300 frames) uploads nothing |
| 3 | `$0008` | player tile DMA | `PlayerSprite_OffScreen` (248334), `CheckPlayerSpriteCache` (248401) | `DmaPlayerTilesToVram` (252043), `UpdateFrameDialogue` (33122) | `NmiHandler` (33579), `DmaPlayerTilesToVram` (252033) | NMI takes the player-tile path instead of `DmaAdhocVramBlock`; see [`nmi-handler.md`](code/bank00/nmi-handler.md) |
| 4 | `$0010` | partial BG3 upload (HUD) | `UpdateHUD_Active` only (33374, 33463; three sites in the asm) after an HP / max HP / gem change or an enemy-bar event | `Bg3TilemapVramDma` | `Bg3TilemapVramDma` | First NMI after the request: `$0140` bytes (five tile rows) from `$7F:0280` to VRAM words `$7840`-`$7983` (staging offsets `$80`-`$1BF`) |
| 5 | `$0020` | partial BG3 upload (alias) | **nothing** (no instruction sets it, static and 12 runtime passes) | `Bg3TilemapVramDma` (pre-clear at 176239, then `TRB`) | `Bg3TilemapVramDma` | Forced by hand: identical to bit 4 (same VRAM range, same NMI) |
| 6 | `$0040` | sine-table rebuild | `OpenInventoryScreen` close (192143, `TSB #$41`) | `cop_handlers_effects` (726-728, `AND #$FFBF`) | `BuildSineLookupTable` | Stays set (300 frames measured in South Cape, which has no sine HDMA scene); the rebuild path itself was not run |
| 7 | `$0080` | display filter | `HandleChestInteraction` (173840), `EnemyStatBonusReward`, item use, `MusicAndText`, about twenty NPC / statue / lithograph actors, `sE6_gaia`, `sE8_dark_gaia` | the same actors, `MusicLoadCleanup`, `HandleChestInteraction` (173922) | `RunActors_Normal` (248591) and `RunActors_OverlayOnly` (249202) dispatch, `IsMusicPlaying` (172303), `DarkSpaceInteractionMonitor` (579351) | Only actors with `$1000` in `$10`/`$12` run (`RunActors_DisplayFiltered`). Chest pickup: word `$0080` for one frame in the Herb chest run. Stat reward: about 126 frames, the player does not run |
| 13 | `$2000` | dialogue mode | `DialogueOptions` and `PrintDialogString` (43263) | the same two handlers at their end (43341) | **the Mu bomb countdown actor** (`mu67_bomb.asm:145-147`, offset 435915) | While set the countdown skips its decrement and tick sound: with the bit forced for 360 frames the timer stayed at `$0133`, then resumed at one step per 60 frames. Church dialogue: 4 sets, 4 clears. No other reader exists |
| 14 | `$4000` (`$09ED` bit 6) | HUD off | `OpenInventoryScreen` (191785, stores exactly `$4000`), `BootLogoInit` (`TSB #$4000`), title / diary / credits / prologue (as `$4001`), `sF7_credits` (644718) | `SceneCmd_ConfigDisplay` (166740, `TRB #$40` on `$09ED`) | `UpdateHUD` (33286), `LoadHudTilemap` (253645) | `UpdateHUD` returns at once: no HP / gem / enemy-bar redraw; a HUD already on screen stays with stale numbers. In scene `$FA` the HP pips and gem count never appear while set and appear once it is cleared. The inventory store of `$4000` is undone by the scene display command two frames later (stored at frame 389, cleared at 391), but `UpdateHUD` is not called while the overlay loop runs, so no HUD shows anyway |
| 15 | `$8000` (`$09ED` bit 7) | BG3 upload gate | **nothing** (no instruction sets it) | `GlobalInputHandler` PAUSE path (`TRB #$8000`, 229493; already clear in the one run that executed it) | `Bg3TilemapVramDma` (176184, `BPL`) | Forced by hand: the BG3 upload is suppressed in every NMI, the request bits stay pending, and the upload runs in the first NMI after the bit is cleared |

Reading the table:

- **Requests are one-shot.** Setting bit 0, 4 or 5 costs exactly one DMA in the next NMI and no more; nothing re-arms it. A routine that rewrites `bg3TilemapBuffer` must set bit 0 (or bit 4 for rows 2-6) after the write, never before it.
- **Bit 5 is dead.** Only bit 4 is ever requested (`UpdateHUD`); bit 5 is a second route to the same partial upload with no caller.
- **Bit 13 is not a HUD or input mask.** It only freezes the Mu bomb countdown during text. HUD suppression is bit 14. Earlier notes that said "no reader of bit 13" were wrong.
- **Bit 14 vs `$4001`.** Scene scripts set bit 14 together with bit 0 (`$4001`): HUD off and one full BG3 upload.
- **Vanilla vs rebuilt button mapping.** In the vanilla O build the logical "cancel" mask `$4000` of the inventory is the physical **Y** button (B does nothing there); the baserom's remapped build makes the same logical bit **B**. Input mask words in docs that cite `$4000` are logical joypad bits, not the displayMode bit of the same value.
- **Whole-word writers.** `ClearSceneState` clears the word (`STX`, `scene_lifecycle.asm:797`); `UpdateHUD_Active` saves bit 0 on entry and restores it on exit (33300, 33489, 33496); `OpenInventoryScreen` pushes the word, stores `$4000`, and pops it on close before OR-ing `$41`.

#### Player Flags Reference (`$09AE`)

| Bit | Hex | Name | Meaning | Set by | Cleared by | Tested by |
|-----|-----|------|---------|--------|-----------|-----------|
| 0 | `$0001` | attack request | Attack button accepted; the attack/ability flow is running. Briefly set, then cleared as soon as the ability hands control back | `WillAttackDispatch` | `AttackSystemEntry` (every frame), `AuraBarrier` sustain, `EquippedIcon` | Aura orbital spawner (re-press = shrink); `ValidateAttackContinue` (`$2B00`) |
| 1 | `$0002` | body slam/charge attack | Body slam / charge attack (applied during Psycho Dash). This is the state that makes breakable walls and statues get destroyed. Written as `$0802` by `RunAttackFlagSetup` and `$2002` by `SpinDashMain` (the disassembly labels these Psycho Slider and Spin Dash) | `RunAttackFlagSetup`, `SpinDashMain` | `RunAttackCleanup`, Spin Dash cleanup, `UnlockPlayerAfterGlide` | `ir20_statue`, `ir26_statue`, `sg51_statue`, `dm3D_breakable_wall`, `dm40_trapped_slave`, `it19_breakable_wall`, `av70_crawlspace`, `pyDD_teleporter` |
| 2 | `$0004` | sprite redraw | Player sprite must be re-uploaded: set when the player is off-screen, cleared when the sprite cache is refreshed | `PlayerSprite_OffScreen` | `CheckPlayerSpriteCache` | `CheckPlayerSpriteCache` |
| 3 | `$0008` | **combat lock** | Combat is disabled (non-combat area or scripted lock): `RunActors_Normal` strips the attack button (`$0080`) from `joypadCurrent` every frame, `AttackSystemEntry` kills the attack companion at spawn time, the Start button shows a PAUSE overlay instead of the radar, and the scene loaders pick the non-combat FX palette/VRAM set. **Not** a death or "disabled" flag | `InitActorFromSceneData` (player spawn type bit `$02`), cutscene/minigame scripts (`daC6_snake_panic`, `dc2F_adrift`, `mu67_vampires`, `sp5A_villagers`) | `ClearSceneState` (all flags), `daC6_snake_panic`, `fr32_kidnapper` | `RunActors_Normal`, `AttackSystemEntry`, `GlobalInputHandler`, `LoadScenePalettes`, `LoadPlayerGraphics`, overlay patches |
| 4 | `$0010` | terrain shake | landing shake of Freedan's ledge-jump drop attack (479 frames): actors without immunity flags are frozen (`RunActors_PauseFiltered`) and enemies that get hit die outright | `ImpactTerrainShake` | `ImpactTerrainShake` | `RunActors_Normal`, `combat_collision` damage code |
| 5 | `$0020` | boss defeated | Boss-defeat sequence latch: stops `CheckPlayerDeath` from killing the player and arms `BossClearRewardHandler` | boss death scripts (`sg55_viper`, `gw8A_sand_fanger`, `ir29_castoth`, `pyDD_mummy_queen`, `mu67_vampires`) | `mu67_vampires`, `ClearSceneState` | `CheckPlayerDeath`, `BossClearRewardHandler` |
| 6 | `$0040` | unused | Never read or written | | | |
| 7 | `$0080` | sprite priority | Behind-wall rendering mode for the Dark Friar trail. Player spawn type bit `$04` would set it, but no shipped scene does | `InitActorFromSceneData` | `InitActorFromSceneData` (cleared with `$0008` at spawn) | `DarkFriarTrail*` |
| 8 | `$0100` | forced walk | Extended-warp forced walk (camera pan + automatic walking) in progress. Locks the camera target, pauses camera drift, aborts an attack in progress, guards against re-entering the warp | `StartForcedWalk` | `CheckWarpRectangles` (no warp hit) | `camera_scroll_controller`, camera drift, `ExecuteForcedWalkWarp`, attack validation (`$2B00`) |
| 9 | `$0200` | game over | Player HP reached zero; the game-over sequence owns the player. Suppresses UI input and movement | `CheckPlayerDeath` | `ClearSceneState` (all flags are zeroed on scene reset) | `GlobalInputHandler`, `PlayerMoveController` (`$0A00`), `HitStaggerReleasePlayer`, attack validation, boss scripts |
| 10 | `$0400` | unused | Never read or written | | | |
| 11 | `$0800` | script/ability lock | Player controller suspended by a script or special move: cutscenes, the ledge-jump, ladder and wall-shimmy states, the Psycho Slider glide triggers, chest opening, Psycho Slider, Aura Barrier, Dark Space. Blocks movement, menus (Select/Y), run button and further hit stagger | ~110 sites: cutscene scripts, ledge-jump / ladder / shimmy entries, slider-glide triggers, `ChestOpeningActor`, `RunAttackFlagSetup`, `AuraBarrierMain`, ramps | cutscene scripts, `UnlockPlayerAfterGlide`, `AuraBarrierEnd` | `PlayerMoveController` (`$0A00`), `GlobalInputHandler` (`$2800`), `ApplyPlayerHitstun`, attack validation, run button |
| 12 | `$1000` | on slope | Player is traversing or has stopped on a slope/ramp tile; slope physics owns the motion | `slope_ramp_physics`, `player_move_ramps`, `player_move_west` | `SlopeFlatDecelerate`, `PlayerMoveController` (blocking overrides it) | `PlayerMoveController` (`$3000`), `slope_ramp_physics`, Psycho Slider gate, attack validation (`$3A00`), run button |
| 13 | `$2000` | guard/channel stance | Standing still in a channelled stance: blocking, Dark Friar cast, Spin Dash charge. D-pad velocity is zeroed | block loop (`loc_02CA58`), `DarkFriarMain`, `SpinDashMain` | `PlayerIdleEntry` (`$2800`) | `PlayerMoveController` (`$3000`), `GlobalInputHandler` (`$2800`), attack validation, run button |
| 14 | `$4000` | unused | Never read or written | | | |
| 15 | `$8000` | sprite override | The body sprite was set directly with `SetPlayerSpriteDirect` (COP `$8E`): transformations and ability poses. The sprite decomposer reads the body index from `animScratch2` instead of the form table | `SetPlayerSpriteDirect` | `SetActorBody` (`actor_pool`), `ClearSceneState` | `DecomposePlayerSprites`, `GetPlayerFacingDirection`, `CheckAttackChargeable` |

**Composite masks** used in combined tests:

| Mask | Bits | Used by | Meaning |
|------|------|---------|---------|
| `$0088` | 7, 3 | `InitActorFromSceneData` | Cleared at every player spawn before the scene bits are applied |
| `$0802` | 11, 1 | `RunAttackFlagSetup` | Body slam/charge attack with script lock |
| `$2002` | 13, 1 | `SpinDashMain` | Body slam/charge attack with stance |
| `$0A00` | 11, 9 | `PlayerMoveController` | Script lock or game over: movement controller skips the frame (`HitStaggerReleasePlayer` tests the same mask before restoring `PlayerIdleEntry`) |
| `$1800` | 12, 11 | `ApplyInteractionDamage` | Slope or script lock: no new hit stagger |
| `$2800` | 13, 11 | `PlayerIdleEntry`, `GlobalInputHandler` | Cleared on idle; blocks Select/Y while set (Start still works) |
| `$2A00` | 13, 11, 9 | `AttackSystemEntry` | Stance, script lock or game over: no attack polling |
| `$2B00` | 13, 11, 9, 8 | `ValidateAttackContinue` | As `$2A00` plus forced walk: aborts an attack in progress |
| `$3000` | 13, 12 | `PlayerMoveController` | Stance or slope: D-pad velocity forced to zero |
| `$3800` | 13, 12, 11 | `run_button_main` | No sprinting while in a stance, on a slope or script-locked |
| `$3A00` | 13, 12, 11, 9 | `ValidateAttackReady` | Pre-attack check: stance, slope, script lock or game over |

**How `$0008` gets set at spawn.** `InitActorFromSceneData` builds the player's actor flags as `((typeByte & $F6) << 8) | WRAM[$06F0]`; the `$0200`/`$0400` bits of the result are then copied to `playerFlags` `$0008`/`$0080`. The type byte comes from the player's `actor-spawn` entry in `scene_actors.asm`: bit `$02` selects the combat lock. Of the 239 scenes, 109 (towns, cutscene rooms, overworld: types `$02`/`$32`) lock combat and 130 (dungeons, boss lairs, types `$00`/`$30`) allow it. `$06F0` ("default actor properties") holds a low byte of 0 that nothing writes, but the word is not constant: `SceneCmd_ConfigDisplay` stores the byte `$06F1` (from bits 4-5 of byte +4 of the display preset record: `$20` in 74 of 85 stores, `$10` in 11), so the `$2000` / `$1000` bits are ORed into the actor flags of every spawn in those scenes.

**Quirk:** in `RunActors_Normal` the `$0008` branch loads `$0080` into A, so the following `BIT #$0010` pause test reads `$0080` rather than `playerFlags`. The terrain-shake freeze therefore only works in combat-allowed scenes (it is never triggered in the others).

**Hook placement.** Anything that must run in every scene (e.g. the run button and item swapping) cannot live in `AttackSystemEntry`: the attack companion kills itself at spawn when `$0008` is set. Use the player input host actor (`baserom/player-input/player_input_core.asm`).

### 2.7 Event & WRAM Flags ($0A00–$0AA3)

Two bitfield arrays provide the primary persistence mechanism for game state.

| Address | Size | Capacity | Name | Description |
|---------|------|----------|------|-------------|
| `$0A00`–`$0AA3` | 164 B | 1312 flag bits | `eventFlags` | **Script flag bit array** (flag N = bit N AND 7 of byte `$0A00 + N/8`) — chests opened, bosses defeated, switches flipped, red jewel collection. Flags `$0000`–`$000F` (`$0A00`–`$0A01`) are scene scratch: `ClearSceneState` zeroes them at every scene load (runtime-verified in warps to scenes `$15`, `$24` and `$08`), and the inventory overlay saves, zeroes and restores them (flag `$FF` is cleared on open and set two frames after close). All other flags survive scene transitions and are part of the save block `$0A00`–`$0BFB`. Accessed via `SetEventFlag`, `ClearEventFlag`, `TestEventFlag` and offset wrappers (`+$0100`, `+$0200`, `+$0300`, `+$0510`). Does **not** survive a reset: the boot WRAM clear (`InitSystemVariables`, DMA fill) zeroes `$0A00-$0AFF` in frame 0 even though Mesen2's soft reset keeps WRAM. Example: event flag `$10` (`$0A02` bit 0) is the boot-logo phase latch (set at frame 203, cleared at frame 343); a reset with it set (at the title, or set by the game during the second logo) still shows the Nintendo logo first. Bytes `$0AA4`–`$0AB3` are not flag storage: `$0AA6`, `$0AAC`, `$0AB0` and `$0AB2` are 16-bit state words and `$0AB4` starts `inventorySlots`. |
| `$0A80`–`$0A9F` | 32 B | 256 flags | `wramFlags` | **Dungeon kill and puzzle flags**, indexed by enemy number. Accessed via `SetWramFlag`, `TestWramFlag`. Zeroed by `ClearAllWramFlags` (called when the world map is entered and by `st68_kara` and `sp58_red_eye`) and inline by `game_over_sequence` on a real game over; scene changes do not clear them, so a kill outlives the room (runtime-verified: a killed bat stays dead after leaving to `$0D` and back, and warps to scenes `$15` and `$24` with every byte of the block `$FF` kept `$0A80` = `$FFFF`). Entering the world map zeroes the block (32 byte stores of `ClearAllWramFlags+7`); a real game over (fewer than 100 gems) zeroes it with `GameOverClearFlagsLoop`, a revive (100 or more gems) keeps it. `$0AA0-$0AA2` lie just outside the block and survive both clears. An enemy with enemy number 0 sets no bit and spawns again on every entry. |

> **Bitfield indexing:** `byte_offset = index >> 3`, `bitmask = bitmasks_bit_position[index & 7]` where the mask table at `$00B11D` is `$01,$02,$04,$08,$10,$20,$40,$80`.
>
> **Carry convention (test routines):** Carry **set** = flag is set; carry **clear** = flag is clear (`SEC`, `AND`, `BNE` over `CLC`). A returns the isolated bit mask. The COP handlers branch with `BCS` for "flag set".

### 2.8 Player Stats / Inventory ($0AA0–$0B3F)

| Address | Size | Name | Description | Primary Users |
|---------|------|------|-------------|---------------|
| `$0AA2` | 2 | `abilityBitmask` | Ability availability bitmask — bits select which abilities are unlocked | Player character, attack system |
| `$0AB4`–`$0AC3` | 16 | `inventorySlots` | 16 byte slots, one item ID per byte (0 = empty), no per-slot flags; some code reads a slot as a word and masks it with `$00FF` | All inventory tabs |
| `$0AC4` | 2 | `inventoryEquippedIndex` | Equipped item slot index (`$FFFF` = none) | Inventory use tab, equip cursor |
| `$0AC6` | 2 | `inventoryEquippedType` | Equipped item type ID | Use confirm, HUD |
| `$0ACA` | 2 | `playerMaxHp` | Player's maximum HP — ceiling for HP recovery animation | `UpdateHUD` |
| `$0ACC` | 2 | `cachedPrevMaxHp` | Previous max HP value for HUD change detection | `UpdateHUD` |
| `$0ACE` | 2 | `playerHp` | Player's current HP (decreases from damage, recovers toward max) | `UpdateHUD` |
| `$0AD0` | 2 | `cachedPrevHp` | Previous HP value for HUD change detection | `UpdateHUD` |
| `$0AD4` | 2 | `characterForm` | Current character form: 0 = Will, 1 = Freedan, 2 = Shadow | `SetActorBody`, body swap COPs, `shadow_shimmer` |
| `$0AD6` | 2 | `gemCount` | Current gem count | HUD gem display |
| `$0AD8` | 2 | `gemHundredsDigit` | Gem count ÷ 100 for three-digit display | `UpdateHUD` |
| `$0ADA` | 2 | `cachedPrevGems` | Previous gem count for change detection | `UpdateHUD` |
| `$0ADC` | 2 | `playerDef` | Player's defense stat value | HUD, stat reward actors |
| `$0ADE` | 2 | `playerStr` | Player's strength stat value | HUD, stat reward actors |
| `$0AE4` | 2 | `enemyHealthTimer` | Enemy health bar display countdown (`$001E` frames → 0) | `UpdateHUD` |
| `$0AE6` | 2 | `bg1ConfigMode` | BG1 scroll/config mode; also serves as overlay exit poll flag | Inventory overlay, tab handlers |
| `$0AE8` | 2 | `itemAbilityIndex` | Item/ability index for BG3 description strings | Inventory use, discard, status |
| `$0AF0`–`$0AF8` | 9 | `sceneSaveData` | Scene save data for game-over reload: `$0AF0`/`$0AF2` = save-point warp record (pointer/bank, used on a real game over), `$0AF4`/`$0AF6` = last-warp record (used on a revive), `$0AF8` = `gameOverWakeupFlag` (`DeathWakeupMessage`) | `GameOverSequence` |
| `$0AFA` | 2 | `inventoryTabIndex` | Tab index (0–3: Use, Arrange, Discard, Status); also slot spawn counter during init | Inventory menu, statue display |
| `$0B04` | 2 | (init `$0000`) | Gameplay flag | `InitSystemVariables` |
| `$0B14` | 2 | (init `$003C`) | System flag (60 decimal) | `InitSystemVariables` |
| `$0B22` | 2 | `hpToHeal` | Non-zero triggers HP recovery animation every 8 frames | `UpdateHUD` |
| `$0B28`–`$0B33` | 12 | `hieroglyphSlots` | Six hieroglyph plate slots (words; `$FFFF` = empty), saved with the `$0A00`–`$0BFB` range | `SystemInit` (clears), `pyCD_puzzle`, `item_use_system` |

> **ASM example** — Stat reward actor incrementing HP (`actors-combat-interaction.md`):
> ```asm
> ; e_hp_increase at $E02D
> LDA $0ACA           ; current max HP (playerMaxHp)
> INC                 ; +1 max HP
> CMP #$0028          ; cap check (40 max)
> BCC .store
> LDA #$0028
> .store:
> STA $0ACA
> ```

### 2.9 Input Remapping ($0DA0–$0DC0)

Per-button remapping words. `VBlankWaitAndJoypad` reads the hardware pad from `joypadRaw`; the D-pad (`$0F00`) passes through, and for every other physical button that is pressed and whose remap word is nonzero, that word (an arbitrary 16-bit logical mask) is `TSB`'d into the remapped value, which becomes `joypadCurrent` and `joypadRaw`. A zero word makes the button vanish. The low nibble of a hardware read is always 0, so a word may use `$0008` / `$0004` as software-only logical buttons. The diary menu's Snd/Buttons tab edits these words.

| Address | Size | Name | Physical button (hardware bit) | Default (`system_init`) | With `InputMasks.patch.asm` |
|---------|------|------|--------------------------------|-----------------|---------------------------------|
| `$0DA6` | 2 | `remapR` | R (`$0010`) | `$0010` | `$0010` |
| `$0DA8` | 2 | `remapL` | L (`$0020`) | `$0020` | `$0020` |
| `$0DAA` | 2 | `remapB` | B (`$8000`) | `$8000` | `$4008` |
| `$0DAC` | 2 | `remapA` | A (`$0080`) | `$0080` | `$8080` |
| `$0DAE` | 2 | `remapY` | Y (`$4000`) | `$4000` | `$0040` |
| `$0DB0` | 2 | `remapX` | X (`$0040`) | `$0040` | `$0004` |
| `$0DB2` | 2 | `remapStart` | Start (`$1000`) | `$1000` | `$1000` |
| `$0DB4` | 2 | `remapSelect` | Select (`$2000`) | `$2000` | `$2000` |

> The defaults are identity-mapped. [`InputMasks.patch.asm`](../baserom/player-input/InputMasks.patch.asm) changes the four face-button words to the last column, so in a patched build physical **A** feeds logical `$8000` and `$0080`, physical **B** feeds `$4000` and `$0008`, physical **Y** the bit `$0040` and physical **X** the bit `$0004` (neither bit had an effect in the free field of scenes `$01` and `$0C`; the readers were not traced). The diary menu's Type 1 sets `remapA = $8000`, `remapB = $4000`, `remapX = 0`, `remapY = $0040`; Type 2 only sets `remapX = 0` (what Type 2 does with the patched defaults is unverified).

### 2.10 Actor Pool ($0DBC–$0FFF)

| Address | Size | Name | Description |
|---------|------|------|-------------|
| `$0DBC` | 2 | `activeActorCount` | Count of currently active actors |
| `$0E00`–`$0EFF` | 256 | `actorPoolTable` | Table of available RAM addresses for new actors (freed slots returned here) |
| `$0F00`–`$0FFF` | 256 | `thinkerDataTable` | Main thinker table in `$10`-byte chunks |

### 2.11 Actor Direct-Page Slots ($1000–$1FFF)

Actors use 48-byte (`$30`) direct-page slots: 84 slots from `$1000` to `$1F90` (the pool ends at `$1FC0`, which `SpawnListAppend` and the `SpawnAfter*` COPs return as the "pool full" sentinel). Each actor's ID **is** its DP base address (e.g. the last actor `$1F90` has DP from `$1F90`–`$1FBF`; the player is `$1000`). When COP dispatches to an actor, `TCD` is set to the actor ID, making offsets `$00`–`$2F` access the actor's local control block. Verified at runtime (live slots `$1210`, `$1240`, `$1450`; `InitActorPool`): the stride is `$30`, not `$40`.

| Offset | Size | Name | Description |
|--------|------|------|-------------|
| `$00`–`$02` | 3 | `entryPtr` | Script entry address (16-bit word + bank byte); written by COP continue/branch via `STA $02,S` |
| `$03` | 1 | *(dummy)* | Padding for 24-bit `entryPtr` alignment |
| `$04` | 2 | `prevActorLink` | Doubly-linked list predecessor actor ID |
| `$06` | 2 | `nextActorLink` | Doubly-linked list successor actor ID |
| `$08` | 2 | `waitCounter` | Frame wait/yield/halt countdown; zeroed on spawn and climb lock |
| `$0A`–`$0C` | 3 | `argPtr` | COP dispatch: pointer to first argument byte after opcode |
| `$0C` | 1 | `scriptBank` | Script bank byte (return bank from COP) |
| `$0D` | 1 | *(dummy)* | Padding for 24-bit `argPtr` |
| `$0E` | 2 | `oamXorFlags` | Sprite priority, palette line, H/V flip XOR mask |
| `$10` | 2 | `actorFlags1` | **Flags10** — bit meanings in [Actor flag bits](#actor-flag-bits-flags10--flags12-verified-with-mesen2) below |
| `$12` | 2 | `actorFlags2` | **Flags12** — bit meanings in [Actor flag bits](#actor-flag-bits-flags10--flags12-verified-with-mesen2) below |
| `$14` | 2 | `posX` | Actor pixel X position (NW corner of map = origin) |
| `$16` | 2 | `posY` | Actor pixel Y position |
| `$18` | 2 | `offsX` | Sprite offset from `posX` (used for scratch/probe X in some contexts) |
| `$1A` | 2 | `offsY` | Sprite offset from `posY` (also tile width counter for collision rects) |
| `$1C` | 2 | `offsXMir` | Mirrored sprite offset X (when H-mirror in `$0E` is flipped) |
| `$1E` | 2 | `offsYMir` | Mirrored sprite offset Y |
| `$20` | 1 | `hitboxW` | Hitbox size, West (−X direction). Free if no hitbox. |
| `$21` | 1 | `hitboxE` | Hitbox size, East (+X direction) |
| `$22` | 1 | `hitboxN` | Hitbox size, North (−Y direction) |
| `$23` | 1 | `hitboxS` | Hitbox size, South (+Y direction) |
| `$24` | 2 | `free24` | Free / step counter / target actor index (context-dependent) |
| `$26` | 2 | `free26` | Free / scroll accumulator Y (context-dependent) |
| `$28` | 2 | `sprIdx` | Sprite (graphics) index; animation staging |
| `$2A` | 2 | `sprFrame` | Animation frame of sprite |
| `$2C` | 2 | `moveX` | Movement data / velocity X |
| `$2E` | 2 | `moveY` | Movement data / velocity Y |
#### Reading an actor slot (runtime facts)

- **Freed slots are not cleared.** `UnlinkActor` and the pool return a slot to the free list but leave its fields in place: a dead actor keeps its entry word, `$10`, `$12` and position until the slot is reused or `InitActorPool` zeroes the pool (scene rebuild). A test "entry word != 0" therefore counts dead actors as live. To find the live actors walk the list: start at `$56` (head) and follow `$06` (`nextActorLink`) until it is `0`.
- **The entry bank byte (`$02`) is the HiROM mirror**, not the plain ROM bank: code in ROM bank `$08` shows `$88`, bank `$0A` shows `$8A`, bank `$00` shows `$80`, bank `$03` shows `$83`. Compare `entry >> 16` against the mirrored value.
- **The extended fields are indexed by the actor id itself** (§4.1): the code's `$7F0026,X` with `X = $1210` reads `$7F:1236`, so in a Lua script `currentHp` of a slot `s` is `kit.r16(0x10026 + s)` and the iframe counter `kit.r16(0x10028 + s)` (the harness uses this for every A4 HP read).
- **Memory callbacks** (Mesen2 Lua) report the full effective address, run before the store, and the program counter they see is the address after the accessing instruction; see `plans/extracted-audit/mesen2-investigation-plan.md` §1.2 and §1.3.

#### Actor flag bits (Flags10 / Flags12, verified with Mesen2)

Source: Campaign A of the Mesen2 investigation (`plans/extracted-audit/mesen2-results/A1`–`A4`, ROM O). "Runtime" = observed by a census or a forced-bit run; "static" = read from the code only. Bits not listed are not verified.

| Word | Bit | Meaning | Evidence |
|------|-----|---------|----------|
| `$10` | `$0001` / `$0002` | Depth key read by `SortActorsByDepth+82` (`BIT #$0003`, the only reader seen): `$0002` = draw in front of all actors (COP `SetPriorityMax`, ran 12 times; the landing slide in `PlayerAuraLandOnSolid` sets it too) and wins when both are set; `$0001` = draw behind all actors (COP `SetPriorityMin`, from the extracted source; not run) | runtime (reader, `SetPriorityMax`), static (the rest) |
| `$10` | `$0004` | Solid contact this frame; cleared by `RunActors_PostTick`, set by the tile collision routines | existing note |
| `$10` | `$0008` | **Collision-aware movement selector** (`ApplyMovementWithCollision` instead of `ApplyMovement`); not "grounded", not "player-hit". Cleared on the player Will walks through a wall that stops the control run | runtime (A3 X3) |
| `$10` | `$0010` | Invincible: `ApplyHitDamageToVictim_DamagePath` routes the hit to `HitInvincibleVictim`; also suppresses the blink. No setter ran in 24,190 frames | static |
| `$10` | `$0040` | Dead (set when the victim's HP reaches 0; `$00C0` at the moment `StandardEnemyDefeatHandler` starts) | runtime |
| `$10` | `$0080` | Hit-reaction active (set on a victim by `ApplyHitDamageToVictim_DamagePath`, on the player by `ApplyInteractionDamage`; cleared by `RunActors_Normal`). The player's 60-frame counter is `$7F0028` | runtime |
| `$10` | `$0100` | Player: **vulnerable stance**. Set by `PlayerIdleEntry`, cleared by block, attack, Spin Dash and the run attack. `CombatCollision_NextTarget+19` skips an actor with `$0400` and (`$0040` or `$0100`) as outer-loop source, so with it clear the player is a source and enemy contact hurts it; forced clear: for 160 frames Will took no damage and the enemy took the hit | runtime (A4 K5) |
| `$10` | `$0200` | **Ignore enemy contact** (player): skipped by the normal contact pass (`CombatCollision_InnerLoop`, mask `$76E0`) and sent to the friendly-only interaction pass (`RunInteractionCollision`, `BIT #$0280`). Set by the Aura Barrier, the Spin Dash, the Psycho Slider, the lunge and `StopPlayerOnDeath`. Forced on, an enemy standing on Will for 120 frames did no damage. Not the game-over flag (that is `playerFlags $0200`) | runtime (A2, A3 X4) |
| `$10` | `$0400` | Excluded from the interaction mask `$35C0` and the attack-test mask `$36F0`. Carried by the player; set on a victim only by the inline lethal path (`ApplyHitDamageToVictim_DamagePath+223`, when `playerFlags $0010` or the victim's `$12 $0010` is set); drop pickups are spawned with `$0420` and the body clears it one step later (forced on, the pickup cannot be collected) | runtime (A4 K1, K1c, K1d) |
| `$10` | `$0700` | OR-ed into a picked-up gem by `InteractionDamage_NPCChat` together with the entry `NpcDespawnStub` (the only caller seen): excluded from every collision mask for the one tick before `Die` removes it and its marked child | runtime (A4 K1g) |
| `$10` | `$0800` | Cutscene-active: `RunActors_CutsceneOnly` runs the actor. `PrintDialogString` saves, clears and restores it on the caller; forced on during a text, the handler re-ran 7 times in 12 frames instead of once | runtime (A4 OQ-54) |
| `$10` | `$1000` | Display-filter qualifier: with `displayModeFlags $0080` set (stat reward, `RunActors_DisplayFiltered`) an actor runs if `$10` **or** `$12` has bit 12 | runtime (A4 K2g) |
| `$10` | `$2000` | Hidden / script-driven. Non-player: the script runs but there is no standard movement and no sprite (`RunActors_Normal+45`, `SortActorsByDepth+82`). Player: the sprite is hidden, movement is kept and `PlayerIdleEntry` returns at once. Writers on the player seen at runtime: `StartForcedWalk+20` and `DarkSpaceMonitorStartWarp+19`; cleared by `SyncPlayerToCamera+24` and by the actor pool rebuild (`InitActorPool+54`, which is how the Dark Space warp clears it). `PlayerFallFromHeight` was run (entered the way `awBD_fall_trigger` enters it, B3): the player is lifted 124 px at frame 5, falls 4 px per frame with a one-frame hold every fifth frame, and lands exactly on its original Y at frame 43 (no overshoot, no clamp). Writers found statically but not run: `PlayerSkyGardenJumpLanding` (sets `$2200`, clears `$2000` itself) and `PlayerAuraDescendToFloor` (sets `$2000`, cleared by `PlayerAuraLandOnSolid`) | runtime (A1, A3 X1/X2, A4, B3), static (`player_transition_handlers`) |
| `$10` | `$4000` | Off-screen (`SortActors_OffScreen` sets it, `SortActorsByDepth` and `SyncPlayerToCamera` clear it) | runtime |
| `$12` | `$0001` | Set on the player at init (`PlayerCharacterDef+13`); the recovery-iframe route in `ApplyHitDamageToVictim_DamagePath+300` ran only on non-player victims; effect on the player not shown | runtime (partial) |
| `$12` | `$0002` | Mirror lock read by `ProcessAnimFlag` (+20, +36); set only by scripts, cleared by pool recycle | runtime |
| `$12` | `$0010` | Stagger-immune: the victim is resolved inline (see `$10 $0400`) | static, A1 obs. 12 |
| `$12` | `$0200` | Scripted actor: with it set the talk handler calls `GlobalAmbientDeferToScript` (4 of 4 presses); cleared on the same NPC it calls `GlobalAmbientTalkWithSnapshot` and `GlobalAmbientTalkRestoreActor` instead | runtime (A1 OQ-I044-2) |
| `$12` | `$1000` | Display-filter qualifier (see `$10 $1000`); the death flash needs it to advance while the filter is on | runtime (A4 K2f) |

**Not yet verified** (needs a scene or trigger the sessions did not reach): who clears the player's `$0200` after a boss defeat and whether it survives the two `mu67_vampires` death callbacks; the effect of `$12 $0001` on the player; the `$0008` / `$0200` transitions of `SyncPlayerToCamera` and the `StartMusic` clear of `$10 $1000` (forced walk); the ramp and slider-glide writers of `$0200`; `ClimbX` with `$2000`; `ToggleActorVisibilityFlag` (`sp5B` rooms); a chest-like NPC for `$0700`; the Freejia kidnapper; the `$2F00` damage digits of `PlayerAttackHitTest`; gem types 2 and 3; why drop pickups are spawned with `$0400`.

> **DataCrystal cross-reference:** The DataCrystal Notes page documents the same layout with field names `EntryPtr`, `PrevId`, `NextId`, `WaitTime`, `ArgPtr`, `OamXor`, `Flags10`, `Flags12`, `PosX`, `PosY`, `OffsX`, `OffsY`, `OffsXMir`, `OffsYMir`, `HitboxW`/`E`/`N`/`S`, `Free24`, `Free26`, `SprIdx`, `SprFrame`, `MoveX`, `MoveY`. Our field definitions match exactly.

---

## 3. Bank $7E: High WRAM ($2000–$FFFF)

These regions require long addressing (`LDA $7Exxxx`) since they fall outside the `$0000`–`$1FFF` mirror range.

| Range | Size | Name | Description |
|-------|------|------|-------------|
| `$7E:2000`–`$7E:27FF` | 2 KB | `metatileMapLayer` | MapLayer metatile mappings — RAM→VRAM tile map. Maps RAM tile indices `$00`–`$FF` to eight VRAM character bytes. Written by scene command `$05` (Layers=1). |
| `$7E:2800`–`$7E:2FFF` | 2 KB | `metatileEffectLayer` | EffectLayer metatile mappings — same format for BG2. Written by scene command `$05` (Layers=2). |
| `$7E:3000`–`$7E:3021` | 34 B | `thinkerPoolAddrs` | Table of available RAM addresses for new thinkers |
| `$7E:3100`–`$7E:340F` | ~784 B | `tilemapStaging` | BG tilemap RAM→VRAM staging area. Used for dirty-strip buffering during scroll. Dirty flags at `$7E:3100`/`$7E:3288` (horizontal) and `$7E:3184`/`$7E:330C` (vertical). |
| `$7E:3490`–`$7E:358F` | 256 B | `inventoryBackupPool` | Inventory screen's backup of `$0E00`–`$0EFF` (actor pool table) |
| `$7E:4000`–`$7E:6FFF` | 12 KB | `decompressedTilesets` | Decompressed tilesets, sprite connectivity data. Written by `QuintetLzDecompress` and scene commands `$03`/`$10`. |
| `$7E:7000`–`$7E:9FFF` | 12 KB | `tileStagingBuffer` | During map load: sprite and BG tiles before VRAM push. **Freed after load** — some actors reuse for HDMA tables (e.g. `palace_coffin_hdma_table` builds at `$7E7000`). |
| `$7E:8900`–`$7E:8AFF` | 512 B | `sineTableA` | Precomputed sine table A (built by `BuildSineLookupTable`) |
| `$7E:8B00`–`$7E:8CFF` | 512 B | `sineTableB` | Precomputed sine table B (double-buffered with A) |
| `$7E:A000`–`$7E:BFFF` | 8 KB | `mapLayerTilemap` | MapLayer tilemap (conventionally BG1). `$B000`+ is also the Mode 7 tilemap. Written by scene command `$06` (Layer=1). |
| `$7E:C000`–`$7E:DFFF` | 8 KB | `effectLayerTilemap` | EffectLayer tilemap (conventionally BG2) and Mode 7 tilemap. Written by scene command `$06` (Layer=2). |
| `$7E:E000`–`$7E:EFFF` | 4 KB | `mode7Tilemap` | Mode 7 tilemap (world map screen) |
| `$7E:F000`–`$7E:FFFF` | 4 KB | `thinkerExtendedData` | Additional thinker data in `$10`-byte chunks |

---

## 4. Bank $7F: Extended WRAM ($7F:0000–$7F:FFFF)

### 4.1 Actor Extended Fields ($7F:0000–$7F:002F per slot)

Extended actor state is addressed with the actor id as the X index (`$7F:00xx,X` with `X = $1210` is `$7F:12xx`), so the extended block of slot `s` starts at `$7F:0000 + s` (checked at runtime: the HP read at `$7F:0026 + s` matches the stats table). Each actor has up to `$30` bytes of extended state here.

| Address | Size | Name | Description | Primary Users |
|---------|------|------|-------------|---------------|
| `$7F:0000,X` | 4 | `animScratch` | **AnimScr1** — 4 bytes of scratch for sprite animation COPs. Individual bytes used as sub-pixel accumulators, animation sub-counters, or frame counters depending on context | `MoveToward`, `TickMove`, `InitSmoothMovement`, palette thinkers |
| `$7F:0004,X` | 2 | `retPtr1` | **RetPtr1** — return pointer set by some COPs; used for deferred callbacks and resume-after-wait | Script control COPs |
| `$7F:0006,X` | 3 | `spritesetPtr` | **SprSetPtr** — long pointer to spriteset data (e.g. "Diamond Mine" tileset); `$28` indexes within this | `SetMetasprite`, `SetActorBody` |
| `$7F:000A,X` | 2 | `chatPtr` | **ChatPtr** — how actor interacts with player (NPC talk handler, chest contents, etc.) | Context-dependent |
| `$7F:000C,X` | 2 | `metaspritePtr` | **SprMetPtr** — pointer to metasprite (sprite tile assembly data) | Sprite rendering |
| `$7F:000E,X` | 2 | `animScratch2` | **AnimScr2** — scratch bytes for sprite animation COPs. Used for direction/step totals in movement handlers, thinker header copy, etc. | Smooth follow, movement COPs, thinker init |
| `$7F:0010,X` | 2 | `orbitAngle` | **OrbitAng** — orbiting angle; not reserved by engine. Also used for sound effect ID (WorldMapStream) or follow angle (smooth follow, hitstun distance) | `InitSpiral`, `SpiralStep`, context-dependent |
| `$7F:0012,X` | 2 | `orbitDiameter` | **OrbitDia** — orbiting diameter; not reserved by engine. Also used as sub-step accumulator | `InitSpiral`, `SpiralStep`, `ComputeFollowStep` |
| `$7F:0014,X` | 2 | `loopCounter` | **LoopCntr** — loop counter; not reserved by engine. Used by some COPs as iteration counter, also for sibling sprite index | `LoopInit`, `CopySiblingFollowState` |
| `$7F:0016,X` | 2 | `sprTimer` | **SprTimer** — timer for sprite animation COPs | `AnimLoop` COP |
| `$7F:0018,X` | 2 | `moveXAlt` | **MoveXAlt** — alternate MoveX / target distance X; meaning depends on context | `InitSmoothMovement`, movement COPs |
| `$7F:001A,X` | 2 | `moveYAlt` | **MoveYAlt** — alternate MoveY / target distance Y | `InitSmoothMovement`, movement COPs |
| `$7F:001C,X` | 2 | `parentId` | **ParentId** — if set and conditions met, actor dies with parent | `MarkChildActor`, `DieExit` |
| `$7F:001E,X` | 2 | `retPtr2` | **RetPtr2** — return pointer set by some COPs; used by `LoopDecrement` for loop start PC | `LoopInit`, script control |
| `$7F:0020,X` | 2 | `statsPtr` | **StatsPtr** — pointer to monster's HP/STR/DEF/DP stats table | `StandardEnemyDefeatHandler`, combat |
| `$7F:0022,X` | 2 | `enemyNum` | **EnemyNum** — dungeon-level enemy number for tracking kills | `SetDungeonKillFlag` COP |
| `$7F:0024,X` | 2 | `deathActionIdx` | **DeathIdx** — index of map rearrangement script triggered on death | `StandardEnemyDefeatHandler` |
| `$7F:0026,X` | 2 | `currentHp` | **CurrHp** — actor's current hit points | Combat system |
| `$7F:0028,X` | 2 | `iframeCounter` | **IframeCtr** — invincibility frame counter; positive = stunned, absolute value = iframes remaining. Hit-stun gate measured on the player (B3): while player `$10` bit `$0080` is set and the counter is zero or positive, `PlayerMoveController` freezes the player (no `PlayerMovementTick`); the counter is stepped toward 0 once per frame before the gate (3 → 2 → 1 → 0 freezes 3 frames and movement resumes on the 4th; a poked 0 resumes in frame 1; a negative counter counts up to 0 and the bit clears with it; with the bit clear the counter is not stepped) | Hit stagger, combat |
| `$7F:002A,X` | 2 | `extendedFlags` | **Flags7F2A** — extended state flags — bit 1 = moving; bit `$0020` = hitstun skip; bit `$0004` = execute-after-actors | `SetActorFlags`/`ClearActorFlags` COPs |
| `$7F:002C,X` | 2 | `moveScratch1` | **MoveScr1** — scratch bytes for movement COPs. Commonly holds computed velocity X for smooth movement | `MoveToward`, `ApplyFollowMovement` |
| `$7F:002E,X` | 2 | `moveScratch2` | **MoveScr2** — scratch bytes for movement COPs. Commonly holds computed velocity Y | `MoveToward`, `ApplyFollowMovement` |

> **DataCrystal cross-reference:** Field names now align with DataCrystal canonical names shown in **bold** above: `AnimScr1` (4-byte scratch), `RetPtr1`, `SprSetPtr`, `ChatPtr`, `SprMetPtr`, `AnimScr2`, `OrbitAng`, `OrbitDia`, `LoopCntr`, `SprTimer`, `MoveXAlt`, `MoveYAlt`, `ParentId`, `RetPtr2`, `StatsPtr`, `EnemyNum`, `DeathIdx`, `CurrHp`, `IframeCtr`, `Flags7F2A`, `MoveScr1`, `MoveScr2`.

### 4.2 CGRAM / Palette Buffer ($7F:0A00–$7F:0C02)

| Range | Size | Name | Description |
|-------|------|------|-------------|
| `$7F:0A00`–`$7F:0BFF` | 512 B | `cgramPalette` | Full 512-byte CGRAM palette buffer. DMA'd to PPU `$2122` by `UploadCgramPalette`. Written by scene command `$04` during map loads. |
| `$7F:0C00`–`$7F:0C02` | 3 B | `backdropColors` | Fixed backdrop color bytes written to `$COLDATA` after palette upload | `UploadCgramPalette` |

### 4.3 Adhoc DMA Parameters ($7F:0C03–$7F:0C09)

| Range | Size | Name | Description |
|-------|------|------|-------------|
| `$7F:0C03`–`$7F:0C04` | 2 B | `adhocVramDma` | Source address, low word |
| `$7F:0C05` | 1 B | `adhocVramDmaBank` | Source bank |
| `$7F:0C07` | 2 B | `adhocVramDmaDest` | VRAM destination word. **Also the pending flag**: `DmaAdhocVramBlock` (NMI) runs the transfer when it is nonzero and zeroes it afterwards (one NMI later; 2 when the first NMI skips the block because `dmaSkipFlag` or `displayModeFlags` bit 3 is set) |
| `$7F:0C09` | 2 B | `adhocVramDmaSize` | Byte count. Read by the NMI together with the destination |

**Writers and store order.** Only two code paths stage a transfer: `RadarScreenSetup` (`radar_map_screen.asm`) and the `AdhocVramDma` COP (`$4F`, `cop_handlers_vram.asm`). Both store the **destination before the size**, with no store to the block between the two. The destination arms the transfer, so a writer that can be interrupted by an NMI between the two stores would run the transfer with a stale size; they are safe in the shipped game because **no NMI can run between the two stores**: measured in 27 pairs (11 radar, 16 COP): 0 NMIs and 0 `$36` writes between them, NMITIMEN last written `$01` and the hardware NMI-enable bit clear at both stores (C2 counted 30 pairs, three of them the boot WRAM-fill DMA). See [NMITIMEN state by caller](code/bank02/hardware-and-init.md#nmitimen-state-by-caller-measured) for why actors normally run with the NMI off and the one pass that does not (the first `UpdateFrameDialogue` pass after a scene load runs with NMITIMEN `$81`). A new patch that stages a transfer from code that can run with the NMI on must store the size first. The `ClearSceneState` `STX $0C07` is unrelated: it writes the low-WRAM word `$0C07` with DBR `$81`, not `$7F:0C07`. Boot-time stores to `$7F:0C07`/`$0C09` seen by memory callbacks (PC `$82:9F30`, frame 1) are the WRAM zero-fill DMA of `InitSystemVariables`, not CPU writers.

### 4.4 Actor Callback Tables ($7F:1000–$7F:101F per slot)

Extended callback pointers, indexed by `(actor_id − $1000)`.

| Address | Size | Name | Description | Set By |
|---------|------|------|-------------|--------|
| `$7F:1000,X` | 2 | `onHitCallback` | When hit by player, `entryPtr` is redirected here | `SetOnHit` COP |
| `$7F:1002,X` | 2 | `onDodgeCallback` | When player attacks but misses, `entryPtr` redirected here | `SetOnDodge` COP |
| `$7F:1004,X` | 4 | `onDeathCallback` | When actor dies, `entryPtr` set to this long pointer | `SetOnDeath` COP |
| `$7F:1008,X` | 2 | `onCollideCallback` | When actor collides with player (if `extendedFlags` is so set) | `SetOnCollide` COP |
| `$7F:100A`–`$0F` | 6 | *(free)* | No known use — probably free memory | — |
| `$7F:1010,X` | 8 | `scratch1010` | **Scr1010** — 8 bytes of scratch for some COPs, otherwise free. Used by `InitGravity`/`TickGravity` (acceleration, speed, state) and `InitSpiral` (orbit diameter/angle). Individual words at +0/+2/+4/+6 | `InitGravity`, `TickGravity`, `InitSpiral` COPs |
| `$7F:1018,X` | 4 | `snapResumePtr` | **SnapPtr** — long pointer: COP `$43` (`SnapToGrid`) stores caller here for resume; no other known use | `SnapToGrid` COP |
| `$7F:101C,X` | 2 | `free101C` | **Free101C** — no known reserved use; cleared to zero on actor spawn by `CopyActorState` | — |
| `$7F:101E,X` | 2 | `chainDamage` | **ChainDmg** — when colliding with an actor, damage to deal to it | Collision system |

### 4.5 Actor Loop State ($7F:2100–$7F:2103 per slot)

| Address | Size | Name | Description |
|---------|------|------|-------------|
| `$7F:2100,X` | 2 | `loopStartPcActor` | Loop start PC for actor-type entities (when actor ID < `$1000`) | `LoopInit` |
| `$7F:2102,X` | 2 | `loopCounterActor` | Loop counter for actor-type entities | `LoopInit` / `LoopDecrement` |

### 4.6 OAM Compose Buffer ($7F:3100–$7F:340F)

| Range | Size | Name | Description |
|-------|------|------|-------------|
| `$7F:3100`–`$7F:340F` | ~784 B | `oamComposeBuffer` | Manual OAM table for rendering sprite tiles without needing a full actor. The main loop writes sentinel `$FF` at `$7F:3100 + $00D8` and `$7F:3101 + $00D8` to mark end-of-sprites. |

### 4.7 Inventory Backup ($7F:3490–$7F:38B4)

| Range | Size | Name | Description |
|-------|------|------|-------------|
| `$7F:3490`–`$7F:38B4` | ~1,060 B | `inventorySaveScratch` | Overlay state-sandwich scratch. `SaveGameState` uses MVN block moves to save ~5.5 KB of gameplay WRAM before entering the inventory scene. `RestoreGameState` restores byte-for-byte afterward. |

### 4.8 VRAM Cache Ring Buffer ($7F:4000–$7F:6FFF)

| Range | Size | Name | Description |
|-------|------|------|-------------|
| `$7F:4000`–`$7F:BFFF` | 32 KB | `vramCacheRing` | 4 slots × `$2000` bytes each. Stores VRAM snapshots for the tile-strip content cache. When a scene reloads identical tile data, `RestoreCachedVram` DMAs from here instead of re-decompressing. Slot index tracked in `$0094`. |

### 4.9 Decompression / Tile Staging ($7F:7000–$7F:9FFF)

| Range | Size | Name | Description |
|-------|------|------|-------------|
| `$7F:7000`–`$7F:9FFF` | 12 KB | `decompressStaging` | Scene command `$03` decompresses BG character data here before VRAM DMA. After scene load completes, this memory is **freed** and reused by actors for HDMA tables and scratch buffers. |

> **ASM example** — HDMA table reuse (`thinkers-hdma.md`):
> ```asm
> ; palace_coffin_hdma_table thinker builds HDMA data at $7E7000
> ; This only works because the scene has finished loading by the time the thinker runs
> ```

### 4.10 Collision Layer ($7F:C000–$7F:DFFF)

| Range | Size | Name | Description |
|-------|------|------|-------------|
| `$7F:C000`–`$7F:DFFF` | 8 KB | `collisionLayer` | Runtime collision overlay tilemap. High nibble = dynamic block (ORed by COP `$0B`/`$0C`/`$11` handlers; only `$F0` was ever seen, in 773 cells of 135 scenes six frames after load); low nibble = base tile collision type (`$00`–`$0F`). `ReadCollisionNibble` prefers high nibble when non-zero. Base address stored at `$0080` (hardcoded `$7FC000`). The layer is stored as 256-byte pages of 16 × 16 cells (index = `(((ty>>4)*stride + (tx>>4)) << 8) \| ((ty&15)<<4) \| (tx&15)`, `stride` = `$0693`); the largest layer is 32 pages (8 KB), so it never passes `$7F:DFFF`. |

**What the low nibble is.** A *mask of the four 8 × 8 quadrants* of the 16 × 16 cell. `BuildMetatileFlagTable` (scene command `$05`) takes bit 9 of each of the four tilemap words of a 2 × 2 metatile into one nibble of the flag table (first tile in bit 0) and clears bit 9 in the word; `FillCollisionFromLayer0` then copies `flagTable[mapData[i]]` into cell `i` (`OverlayCollisionFromLayer1` adds layer 1 in dual-layer scenes). Measured on all 223 map scenes (538,112 cells): the low nibble equals the flag-table nibble in every cell of 209 of the 214 single-layer scenes (510,976 cells), and no metatile word in use keeps bit 9 set. The quadrant order (bit 0 top-left, bit 1 top-right, bit 2 bottom-left, bit 3 bottom-right) is the static reading of `BuildMetatileFlagTable`; the runtime data fixes only which bit pairs form the two diagonals (bits 1 + 2 and bits 0 + 3).

Five single-layer scenes change the layer after the build (writer not traced): `$55` viper_lair (20 cells, table `$0E`, layer `$00`), `$6B` angel_village (4 cells, table `$06`/`$09`, layer `$0F`), `$78` watermia (36) and `$D6` pyramid_vader_a (24) (table `$0F`, layer `$00`), `$D7` pyramid_vader_b (2,208, table `$00`, layer `$0F`). The nine dual-layer scenes (`$06EF` bit 0: `$0B $30 $5F $60 $61 $62 $64 $65 $67`) differ from a layer-0 rebuild by the layer-1 overlay, as intended; `$F7` (credits) skips the rebuild, and `$FB $FD $FF` load no map (the layer still holds the previous scene).

**Collision type reference** (census over 223 scenes; "scenes" = scenes that hold the type):

| Type | Quadrants | Count (scenes) | Meaning | Movement Effect |
|------|-----------|----------------|---------|-----------------|
| `$00` | none | 172,620 | Passable (empty) | Free movement |
| `$01` | one quadrant | 2,094 (88) | Passable (variant) | Nonzero for probes (`TileProbeMain` sets carry) |
| `$02` | one quadrant | 328 (23) | **Ladder tile** (Great Wall, Gold Ship, Watermia, Angel Village, Incan Ruins, Freejia, Euro, Sky Garden, ...) | Walking north or south into it with the hitbox over one column sets the player entry to `LadderClimbSouth` / `LadderClimbNorth` (`NorthLadderTile` / `SouthLadderTile`); a straddling hitbox counts it as a wall |
| `$03` | top half | 123 (13) | Slope | Pushes the player south on a vertical stack (Y only; runtime verified) |
| `$04` | bottom-left only | 169 (10) | One-quadrant cell; only in `$3D` and the pyramid rooms `$CC`–`$D6` | Aura landing test (`player_transition_handlers`) |
| `$05` | left half | 335 (28) | West-facing slope (rises toward the east) | Ramp movement: `WestRampDescend` / `WestRampUp`; Y changes 1:1 with X |
| `$06` | top-right + bottom-left | 3,347 (145) | **Diagonal-edge cell** (an edge running from lower left to upper right, "/") | Wall-slide handlers; moves the player 16 px north on its row when entered from the west (runtime) |
| `$07` | — | 893 (12) | **Wall-shimmy tile** (Sky Garden, Babel Tower, Angel Village); not a ladder | Walking west or east into it with Y on a 16-px line sets the player entry to `ShimmyLeftEntry` / `ShimmyRightEntry` (`WestShimmyTile` / `EastShimmyTile`); the shimmy state clears actor flag `$0008`, so `PlayerMovementTick` no longer runs for it |
| `$08` | — | 1,633 (59) | **Ledge-jump cell**: a gap in a ledge edge where the player steps off and falls (Mesen2, South Cape `$01`: Will drops about 87 px off a mossy wall edge onto the roof below). Not a stair, ladder or vine. Present in 59 scenes (Angkor Wat, Pyramid, Sky Garden, Great Wall, Freejia, Gold Ship, Incan Ruins, South Cape, Edward's Castle, Itory and others; none in Mt. Temple); only South Cape was watched | Entered only walking south (`SouthLedgeTile`: sets `playerFlags` `$0800`, player entry `LedgeJumpEntry`); the north handler (`player_move_ns`) treats it as a wall. `LedgeJumpEntry` is also entered by script (`awB3_ledge_jump_trigger`, `pyD0_ledge_jump_trigger`) with no `$08` cell |
| `$09` | top-left + bottom-right | 3,238 (145) | **Diagonal-edge cell** (upper left to lower right, "\\") | Wall-slide handlers; moves the player 16 px south on its row when entered from the west (runtime) |
| `$0A` | right half | 311 (27) | East-facing slope (falls toward the east) | Ramp movement: `EastRampDown` / `WestRampAscend`; Y changes 1:1 with X |
| `$0C` | bottom half | 34 (7) | Slope | Pushes the player north on a vertical stack, through the `slopeFracAccum` filter (runtime verified) |
| `$0E` | three quadrants (all but top-left) | 87,605 (106) | Solid | Every caller treats `>= $0E` as solid |
| `$0F` | all four | 265,381 (197) | Fully flagged cell, the most common nonzero value; also returned for out-of-bounds probes and map indexes `>= $4000` | Solid |

(`$0B` does not occur; `$0D` occurs once in all 223 scenes.) `$06` and `$09` are not south- or north-facing walls: they are the two diagonal-edge cells. On real maps they form diagonal runs one cell per row (South Cape `$01`, the aqueduct `$0D`–`$12`), the two rails of a stair band (Itory Village `$15` rows 20–22: `$06 $05 $05 $05 $06`), the chamfered corners of the Great Wall gate towers (`$85`: `06 0E 09` over `05 0E 0A`) and rounded cave-wall corners (`$3D`); 147 scenes hold at least one, 145 hold each. `$05` / `$0A` cells form vertical stacks capped by them: of 335 `$05` cells the cell below is `$06` in 220 and `$05` in 112; of 311 `$0A` cells it is `$09` in 238 and `$0A` in 71. Census, data-flow check and screenshots: `plans/extracted-audit/mesen2-results/B1_20261030.md`; single-tile walk results: `B2_special_tiles_20261029.md`, `B2_20261030.md`.

### 4.11 Inventory State Backup ($7F:E000–$7F:FFFF)

| Range | Size | Name | Description |
|-------|------|------|-------------|
| `$7F:E000`–`$7F:EFFF` | 4 KB | `invBackupActors` | Inventory screen's backup of `$7E:1000`–`$7E:1FFF` (all actor DP slots) |
| `$7F:F000`–`$7F:FFFF` | 4 KB | `invBackupExtended` | Inventory overlay backup of `$7F:1000`–`$7F:1FFF` (actor extended data) |

---

## 5. DataCrystal Cross-Reference & Validation

The following table compares our analysis against the [DataCrystal RAM map](https://datacrystal.tcrf.net/wiki/Illusion_of_Gaia/RAM_map) and [Notes](https://datacrystal.tcrf.net/wiki/Illusion_of_Gaia/Notes). Status column indicates agreement.

| DC Address | DC Description | Our Address | Our Name | Status |
|------------|----------------|-------------|----------|--------|
| `$003A`–`$003D` | Map header data table address (hardcoded `$8D8000`) | `$003A`–`$003D` | `sceneMetaPtr` | ✅ Match |
| `$004E`–`$0051` | Long pointer to next available RAM for actors | `$004E`–`$0051` | `actorPoolPtr` | ✅ Match |
| `$0052`–`$0055` | Long pointer to next available RAM for thinkers | `$0052`–`$0055` | `thinkerPoolPtr` | ✅ Match |
| `$0056`–`$0057` | Base address of first actor | `$0056`–`$0057` | `actorListFirst` | ✅ Match |
| `$0058`–`$0059` | Base address of last actor | `$0058`–`$0059` | `actorListLast` | ✅ Match |
| `$005A`–`$005B` | Base address of first thinker | `$005A`–`$005B` | `thinkerListFirst` | ✅ Match |
| `$005C`–`$005D` | Base address of last thinker | `$005C`–`$005D` | `thinkerListLast` | ✅ Match |
| `$0066`–`$0067` | DMA channel ready flags | `$0066`–`$0067` | `hdmaEnableMask` | ✅ Match — we clarify these are HDMA channels, not general DMA |
| `$0080`–`$0082` | CollisionLayer base (hardcoded `$7FC000`) | `$0080`–`$0082` | `collisionLayerBase` | ✅ Match |
| `$069E`–`$06A1` | MapLayer/EffectLayer base RAM (hardcoded `$A000`/`$C000`) | `$069E`–`$06A1` | `mapTilemapBases` | ✅ Match |
| `$06AE`–`$06BD` | Hardcoded RAM→VRAM mapping/staging addresses | `$06AE`–`$06BD` | VRAM layout addresses | ✅ Match |
| `$0E00`–`$0EFF` | Table of available RAM addresses for actors | `$0E00`–`$0EFF` | `actorPoolTable` | ✅ Match |
| `$0F00`–`$0FFF` | Main thinker table (`$10`-byte chunks) | `$0F00`–`$0FFF` | `thinkerDataTable` | ✅ Match |
| `$7E:2000`–`$27FF` | MapLayer tilemap RAM→VRAM mapping | `$7E:2000`–`$27FF` | `metatileMapLayer` | ✅ Match |
| `$7E:2800`–`$2FFF` | EffectLayer tilemap RAM→VRAM mapping | `$7E:2800`–`$2FFF` | `metatileEffectLayer` | ✅ Match |
| `$7E:3000`–`$3021` | Thinker pool addresses | `$7E:3000`–`$3021` | `thinkerPoolAddrs` | ✅ Match |
| `$7E:3100`–`$340F` | BG tilemap RAM→VRAM staging | `$7E:3100`–`$340F` | `tilemapStaging` | ✅ Match |
| `$7E:3490`–`$358F` | Item screen's backup of `$0E00`–`$0EFF` | `$7E:3490`–`$358F` | `inventoryBackupPool` | ✅ Match |
| `$7E:4000`–`$6FFF` | Decompressed tilesets/sprite data | `$7E:4000`–`$6FFF` | `decompressedTilesets` | ✅ Match |
| `$7E:7000`–`$9FFF` | Tile staging (freed after load) | `$7E:7000`–`$9FFF` | `tileStagingBuffer` | ✅ Match — we add detail about HDMA table reuse |
| `$7E:A000`–`$BFFF` | MapLayer tilemap | `$7E:A000`–`$BFFF` | `mapLayerTilemap` | ✅ Match |
| `$7E:C000`–`$DFFF` | EffectLayer tilemap | `$7E:C000`–`$DFFF` | `effectLayerTilemap` | ✅ Match |
| `$7F:0A00` | CGRAM buffer | `$7F:0A00`–`$0BFF` | `cgramPalette` | ✅ Match |
| `$7F:0F00`–`$0FFF` | Additional thinker data | `$7E:F000`–`$FFFF` | `thinkerExtendedData` | ⚠️ Note: DC lists as `$7F:0F00`; actual bank depends on context. Both banks have thinker data regions. |
| `$7F:3100`–`????` | Manual OAM table | `$7F:3100`–`$340F` | `oamComposeBuffer` | ✅ Match — we provide the end bound |
| `$7F:C000`–`$DFFF` | CollisionLayer tilemap | `$7F:C000`–`$DFFF` | `collisionLayer` | ✅ Match |
| `$7F:E000`–`$EFFF` | Item screen's backup of `$7E:1000`–`$1FFF` | `$7F:E000`–`$EFFF` | `invBackupActors` | ✅ Match |
| `$7F:F000`–`$FFFF` | Item screen's backup of `$7F:1000`–`$1FFF` | `$7F:F000`–`$FFFF` | `invBackupExtended` | ✅ Match (actor extended backup, not low WRAM) |
| DC `$7e:00`–`$2e` (actor DP) | Actor direct page layout | `$00`–`$2E` in §2.11 | Full actor slot layout | ✅ Match — all 23 named fields match |
| DC `$7f:00`–`$2e` (actor ext) | Actor extended memory layout | §4.1 full table | Full actor extended layout | ✅ Match — names now aligned with DC canonical: `AnimScr1`→`animScratch`, `RetPtr1`→`retPtr1`, `AnimScr2`→`animScratch2`, `OrbitAng`→`orbitAngle`, `OrbitDia`→`orbitDiameter`, `LoopCntr`→`loopCounter`, `RetPtr2`→`retPtr2`, `MoveScr1`→`moveScratch1`, `MoveScr2`→`moveScratch2` |
| DC `$7f:1000`–`$101e` (callbacks) | Actor callback table | §4.4 full table | Full callback layout | ✅ Match — `Scr1010`→`scratch1010`, `Free101C`→`free101C`, callbacks match |

### Notable Additions Beyond DataCrystal

Our analysis documents the following addresses not present in the DataCrystal RAM map:

- **Complete input system** (`$0656`–`$0662`, `$0DA6`–`$0DB4`) — joypad filtering, remapping masks, auto-repeat
- **Full camera/scroll pipeline** (`$068A`–`$06EF`) — 25+ variables for scroll targets, overrides, deltas, bounds
- **Audio handshake** (`$06F2`–`$06FA`) — music state machine, SFX queues, APU sync
- **Player state block** (`$09A2`–`$09F4`) — 20+ player-specific variables including slope physics, speed curves, climb state
- **Complete stats/inventory** (`$0AA2`–`$0B32`) — ability bitmask, 16 inventory slots, equipped item, stat display cache
- **HUD management** (`$0ACA`–`$0B22`) — HP recovery animation, enemy health bar timer, cached stat comparisons
- **Display mode flags** (`$09EC`–`$09ED`) — dialogue, BG3 mode, stat refresh, HUD disable
- **DMA control** (`$00AC`–`$00B2`, `$0800`) — VRAM DMA parameters, skip flag
- **VRAM cache ring buffer** (`$7F:4000`–`$7F:BFFF`) — 32 KB tile-strip content cache
- **Sine lookup tables** (`$7E:8900`–`$7E:8CFF`) — double-buffered precomputed sine

---

## 6. Sources

| Source | Role |
|--------|------|
| `gaia-source/docs/code/bank00/*.md` | Bank $00 system core, NMI, COP dispatch, actors, thinkers, camera/scroll documentation |
| `gaia-source/docs/code/bank02/*.md` | Bank $02 hardware init, scene engine, player character, movement physics, inventory documentation |
| `gaia-source/src/system/engine/*.asm` | Live extracted ASM — ground truth for WRAM address usage |
| `gaia-source/src/actors/player/*.asm` | Player actor ASM — slope physics, attack system, dark space palette |
| `db-us/names/bank00.json`, `bank02.json` | Named address entries for bank $00 and bank $02 |
| `gaia-source/us/blocks.json` | Block/part structure definitions |
| `gaia-source/us/overrides.json` | Per-address register state corrections |
| [DataCrystal RAM map](https://datacrystal.tcrf.net/wiki/Illusion_of_Gaia/RAM_map) | External RAM map — validated against |
| [DataCrystal Notes](https://datacrystal.tcrf.net/wiki/Illusion_of_Gaia/Notes) | External actor/thinker documentation — validated against |

---

*Generated from deep analysis of the complete Illusion of Gaia US ROM.*
*Cross-referenced against DataCrystal community documentation.*
*Last updated: 2026-09-08*
