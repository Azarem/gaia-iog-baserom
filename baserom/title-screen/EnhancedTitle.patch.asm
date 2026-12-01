; Restore the v0.051 title scene using the Retranslation scene layout.
?INCLUDE 'system_strings'
?INCLUDE 'scene_meta'
?INCLUDE 'scene_thinkers'
?INCLUDE 'sFC_title_intro'
?INCLUDE 'sFC_title_start_handler'

!displayModeFlags  09EC
!cgramPalette      7F0A00
!TM                212C
!gfxCacheIdxB      064A

system_strings.consolestring_01DA47! |[PAL:4][POS:50,4]PUSH START BUTTON|
system_strings.consolestring_01DA5E! |[PAL:0][POS:9C,3]  AND TIME  [PAL:0][POS:08,6](C) 1994  QUINTET/ENIX[POS:48,6]MARIKO OHARA/MOTO HAGIO[POS:8E,6]YASUHIRO KAWASAKI|

scene_meta.scene_meta_00FC! [
  display-mode < #25 >
  music < #1F, #00, @bgm_illusion_of_gaia >
  bitmap < #00, #20, #00, @gfx_title, #00 >
  palette < #00, #80, #00, @pal_title >
  tileset < #00, #20, #00, #03, @set_title >
  tilemap < #01, @map_title >
  tilemap < #02, @map_title_effect >
  bitmap < #00, #10, #10, @gfx_title_actors, #01 >
  palette < #00, #60, #A0, @pal_title_actors >
  spritemap < #$04F4, #00, @spm_title_actors >
]

scene_thinkers.thinker_spawn_0CEB2F! [
  thinker-spawn < #74, @ambient_palette_cycler >
  thinker-spawn < #00, @ending_comet_dma_setup >
  thinker-spawn < #00, @ending_comet_sine_hdma >
  thinker-spawn < #24, @scanline_band_hdma_thinker >
]

sFC_title_intro.TitleIntroInit! {
    LDA #$4001
    TSB $displayModeFlags
    LDA #$0000
    STA $cgramPalette
    COP [CopyPalette] ( @pal_title, #00, #00, #08 )
    COP [CopyPalette] ( @pal_ending_comet, #00, #00, #08 )
    COP [SpawnAfterAbsFlags] ( @TitleLeftFigure, #$0060, #$00B6, #$1800 )
    COP [SpawnAfterAbsFlags] ( @TitleCenterFigure, #$0080, #$00B6, #$1800 )
    COP [SpawnAfterAbsFlags] ( @TitleRightFigure, #$00A0, #$00B6, #$1800 )
    COP [SpawnAfterAbsFlags] ( @TitleCometSprite, #$0048, #$0048, #$1800 )
    SEP #$20
    LDA #$17
    STA $TM
    REP #$20
    LDA #$0804
    STA $gfxCacheIdxB
    COP [WaitByte] ( #B3 )
    COP [RunBg3Script] ( @system_strings.consolestring_01DA5E )
    COP [WaitByte] ( #77 )
    COP [RunBg3Script] ( @system_strings.consolestring_01DA47 )
    COP [WaitWord] ( #$09D3 )
    COP [SetFlagByte] ( #F4 )
    LDA #$0804
    STA $gfxCacheIdxB
    COP [QueueMapChange] ( #8C, #$0000, #$0000, #00, #$1100 )
    COP [SetEntryHere]
    RTL
}

TitleLeftFigure {
    COP [SetSpritePriority] ( #30 )
    COP [9C] ( @TitleCompanionSprite, #$1000 )
    COP [SetEntryHere]
    COP [80] ( #00 )
    COP [89]
    RTL
}

TitleCenterFigure {
    COP [SetSpritePriority] ( #30 )
    COP [9C] ( @TitleCompanionSprite, #$1000 )
    COP [SetEntryHere]
    COP [80] ( #01 )
    COP [89]
    RTL
}

TitleRightFigure {
    COP [SetSpritePriority] ( #30 )
    COP [9C] ( @TitleCompanionSprite, #$1000 )
    COP [SetEntryHere]
    COP [80] ( #02 )
    COP [89]
    RTL
}

TitleCompanionSprite {
    COP [B7] ( #0A )
    COP [SetSpritePriority] ( #30 )
    COP [SetEntryHere]
    COP [80] ( #03 )
    COP [89]
    RTL
}

TitleCometSprite {
    COP [SetSpritePriority] ( #20 )
    COP [SetEntryHere]
    COP [80] ( #04 )
    COP [89]
    RTL
}

; Share the prologue's raw Start polling and the current diary transition.
sFC_title_start_handler.TitleStartDelayedInit! {
    BRA TitleStartPollInit
}
