; ==============================================================================
; New Game Plus - fifth diary menu option and carry-over load
; ==============================================================================
; What it does: When DiaryScanSramSlots sees epilogue flag ($0DC6), enables a
;   fifth tab "New Game +"; confirm loads slot then clears most WRAM progress
;   while keeping selected carry-over state; extends window DMA for 5th highlight.
; Vanilla behavior: Four diary tabs only; DiaryMenuInit always printed 4-option
;   dialog; tab dispatch had four handlers; SRAM scan did not set menu flag $20.
; Hooks (overrides): sFA_diary_menu.DiaryMenuInit, DiaryMainMenuEntry,
;   DiaryTabCursorUp/Down, DiaryTabConfirm, diary_tab_dispatch_table,
;   DiaryScanSramSlots (+ DiaryScanSramSlots_StoreLastUsed, DiaryScanSramLoop, DiaryScanSramSlots_ChecksumMismatch);
;   diary_menu_window_dma.DiaryBandTab3PlusQueue (fifth tab window band).
; Adds: diary_ngp_option, diary_ngp_confirm, diary_ngp_str; dma_data_extra table.
; Depends on: sFA_diary_menu, chunk_03BAE1, thinker_00BBAF include, LoadGameState_Scene.
; State: $0D92/$0D96/$0D98 cursors; $0D98 tab index (4 entries when $20 set);
;   $0DC6 per-slot NGP flag; clears $0A00-$0B28 ranges on NGP confirm.
; Hazards: DiaryScanSramSlots override is large; COP/C2 camera path; sets
;   playerFlags $2800 on init; NGP confirm calls ApplySoundAndRemap after load.
; ==============================================================================
?BANK 0B

?INCLUDE 'system_strings'
?INCLUDE 'chunk_03BAE1'

--------------------------------------------------

diary_ngp_option {
    JSR $&DiaryMenuClearVram
    COP [6B] ( &dialogstring_0BF437 )
    COP [C8] ( &DiaryRenderSlotStats )
    COP [BD] ( @consolestring_01EADC )
    LDA $0D8C
    AND #$0003
    STA $0D92

  diary_ngp_stub:
    COP [C2]
    LDA #$000C
    STA $7F101C, X
    COP [C8] ( &DiaryCameraPan )
    COP [E2] ( @diary_ngp_stub )
    COP [40] ( #$0800, &DiaryStartSlotUp )
    COP [40] ( #$0400, &DiaryStartSlotDown )
    COP [BranchIfPressed] ( #$8000, &diary_ngp_confirm )
    COP [BranchIfPressed] ( #$4000, &DiaryStartCancel )
    RTL 
}

diary_ngp_confirm {
    LDA $0656
    ORA $0658
    STA $0658
    LDA $0D92
    ASL
    TAY
    LDA $0DC6, Y
    BNE diary_ngp_continue
    COP [06] ( #12 )
    RTL

  diary_ngp_continue:
    COP [06] ( #11 )


    LDA $0D92
    STA $0D8C
    LDA #$FFFF
    STA $0D92
    LDA $0D8C
    STA $306000
    JSL $@LoadGameState_Scene
    ;BCS code_0BE433
    JSR $&ApplySoundAndRemap
    LDA $0AB2
    STA $0AAC

    LDA #$0000
    LDY #$005E
  flag_clear_top:
    STA $0A00, Y
    DEY
    DEY
    BPL flag_clear_top

    LDY #$0020
  dungeon_clear_top:
    STA $0A80, Y
    DEY
    DEY
    BPL dungeon_clear_top

    LDY #$000E
  inventory_clear_top:
    STA $0AB4, Y
    DEY
    DEY
    BPL inventory_clear_top

    STA $0AD4
    STA $0AC6
    DEC
    STA $0AC4

    LDY #$000A
  wall_clear_top:
    STA $0B28, Y
    DEY
    DEY
    BPL wall_clear_top

    SEP #$20
    STZ $0B55              ; Herb stock and capacity belong to the new journey.
    STZ $0B5C
    STZ $0B5D              ; Clear any refill waiting for a free inventory slot.
    LDA #$80
    TRB $0B54
    INC $0B54
    REP #$20

    COP [26] ( #08, #$0050, #$00A0, #00, #$1200 )
    LDA #$2800
    TRB $playerFlags
    COP [E0]
}

diary_ngp_str     `[DLG:6,A][SIZ:A,4]Start Journey[N]Erase Trip Diary[N]Copy Trip Diary[N]New Game +`

--------------------------------------------------
?INCLUDE 'sFA_diary_menu'
--------------------------------------------------

sFA_diary_menu.DiaryMenuInit! {
    LDA #$0000
    STA $7F0A00
    SEP #$20
    STA $TM
    REP #$20
    LDA #$FFFF
    STA $0D92
    STA $0D96
    STA $0D98
    LDA #$4001
    TSB $09EC
    SEP #$20
    LDA #$88
    STA $W34SEL
    LDA #$22
    STA $WOBJSEL
    REP #$20
    LDA #$0000
    STA $7F0A00
    LDA #$0003            ; Use Normal text speed until a journal is loaded.
    TRB $0B3A
    LDA #$0000
    STA $0B04
    LDA #$0001
    STA $00EE
    SEP #$20
    LDA #$01
    STA $TM
    LDA #$04
    STA $TS
    LDA #$82
    STA $CGWSEL
    LDA #$41
    STA $CGADSUB
    REP #$20
    LDA #$0080
    STA $068A
    STA $06BE
    LDA #$0300
    STA $068E
    STA $06C2
    LDA #$3000
    TSB $joypadMaskStd
    LDA #$2800
    TSB $playerFlags
    JSR $&DiaryScanSramSlots
    COP [BD] ( @consolestring_01EADC )
    LDA $20
    BEQ diary_menu_normal
    COP [6B] ( &diary_ngp_str )
    BRA diary_menu_continue

  diary_menu_normal:
    COP [6B] ( &dialogstring_0BF3F4 )

  diary_menu_continue:
    LDA #$0F00
    STA $joypadMaskInv
    STZ $18
    COP [C1]
    LDA $0654
    BNE DiaryMenuSceneReadyJoin
    RTL 
}

-----------------------------------------------

sFA_diary_menu.DiaryTabCursorUp! {
    COP [06] ( #10 )
    LDA $20
    BEQ diary_main_dec_normal
    LDA $0D98
    DEC 
    BPL DiaryTabCursorUpStore
    LDA #$0003
    BRA DiaryTabCursorUpStore
}

diary_main_dec_normal {
    LDA $0D98
    DEC 
    BPL DiaryTabCursorUpStore
    LDA #$0002
}

------------------------------------------------

sFA_diary_menu.DiaryMainMenuEntry! {
    LDA $20
    BEQ diary_print_normal
    COP [6B] ( &diary_ngp_str )
    BRA DiaryTabSelectResetCursors

  diary_print_normal:
    COP [6B] ( &dialogstring_0BF3F4 )
}

------------------------------------------------

sFA_diary_menu.DiaryTabCursorDown! {
    COP [06] ( #10 )
    LDA $20
    BEQ diary_main_inc_normal
    LDA $0D98
    INC 
    CMP #$0004
    BCC DiaryTabCursorDownStore
    LDA #$0000
    BRA DiaryTabCursorDownStore
}

diary_main_inc_normal {
    LDA $0D98
    INC 
    CMP #$0003
    BCC DiaryTabCursorDownStore
    LDA #$0000
}

-----------------------------------------------

sFA_diary_menu.DiaryTabConfirm! {
    COP [06] ( #11 )
    LDA $0656
    ORA $0658
    STA $0658
    LDA $0D98
    CMP #$0003
    BCC diary_confirm_valid
    BNE diary_confirm_invalid
    LDA $20
    BEQ diary_confirm_invalid
    LDA #$0003
  diary_confirm_valid:
    STA $0000
    LDA #$FFFF
    STA $0D98
    COP [D9] ( #$0000, &diary_tab_dispatch_table )
  diary_confirm_invalid:
    STZ $0D98
    RTL
}

sFA_diary_menu.diary_tab_dispatch_table! [
  &DiaryStartJourney   ;00
  &DiaryEraseTab   ;01
  &DiaryCopyTab   ;02
  &diary_ngp_option   ;03
]

-----------------------------------------------
;Code for loading diary data into temp variables

sFA_diary_menu.DiaryScanSramSlots! {
    PHX 
    LDA #$0000
    STA $0D74
    STA $0D76
    STA $0D78
    STA $0D7A
    STA $0D7C
    STA $0D7E
    STA $0D80
    STA $0D82
    STA $0D84
    STA $0D86
    STA $0D88
    STA $0D8A
    STA $0DC0
    STA $0DC2
    STA $0DC4
    STA $0DC6
    STA $0DC8
    STA $0DCA
    LDA #$0002
    STA $24
    STZ $26
    STZ $20
    LDA $306000
    CMP #$0003
    BCC DiaryScanSramSlots_StoreLastUsed
    LDA #$0000
    STA $306000

  sFA_diary_menu.DiaryScanSramSlots_StoreLastUsed!:
    STA $0D8C

  sFA_diary_menu.DiaryScanSramLoop!:
    LDA $24
    XBA 
    ASL 
    TAX 
    JSL $@ComputeSaveChecksum
    LDA $0018
    CMP $3063FC, X
    BNE diary_noload
    LDA $001C
    CMP $3063FE, X
    BNE diary_noload
    BRA diary_preload

  diary_noload:
    CLC
    JMP DiaryScanSramSlots_NextSlot

  diary_preload:
    PHX 
    LDA $24
    ASL 
    TAY 
    TXA 
    CLC 
    ADC #$0B12
    SEC 
    SBC #$0A00
    TAX 
    LDA $306200, X
    STA $0D74, Y
    LDA $01, S
    CLC 
    ADC #$0ACA
    SEC 
    SBC #$0A00
    TAX 
    LDA $306200, X
    STA $0D7A, Y
    LDA $01, S
    CLC 
    ADC #$0ADC
    SEC 
    SBC #$0A00
    TAX 
    LDA $306200, X
    STA $0D80, Y
    LDA $01, S
    CLC 
    ADC #$0ADE
    SEC 
    SBC #$0A00
    TAX 
    LDA $306200, X
    STA $0D86, Y
    LDA $01, S
    CLC 
    ADC #$0B54
    SEC 
    SBC #$0A00
    TAX 
    LDA $306200, X
    AND #$007F
    BEQ $01
    INC
    STA $0DC0, Y
    LDA $306200, X
    BIT #$0080
    BEQ $06
    LDA #$0001
    STA $0DC6, Y
    STA $20
    PLA 
    SEC 
}

sFA_diary_menu.DiaryScanSramSlots_ChecksumMismatch! {
}


------------------------------------------------
?INCLUDE 'thinker_00BBAF'
------------------------------------------------
;Enable 5th menu option highlight

diary_menu_window_dma.DiaryBandTab3PlusQueue! {
    DEC 
    BNE code_extra
    COP [02] ( @diary_band_tab3, #26 )
    RTL 
}

code_extra {
    COP [02] ( @dma_data_extra, #26 )
    RTL 
}

dma_data_extra [
  dma-channel < #10, #FF, #00 >   ;00
  dma-channel < #7F, #FF, #00 >   ;00
  dma-channel < #0F, #30, #D0 >   ;01
  dma-channel < #60, #FF, #00 >   ;02
]
