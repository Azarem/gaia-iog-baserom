?BANK 03
?INCLUDE 'item_use_system'
?INCLUDE 'debug_menu_core'
?INCLUDE 'vram_buffer_clear'

!displayModeFlags 09EC
!INIDISP          2100

item_use_system.ItemHandlerJumpTable#5A: &UseItem_DebugRing

UseItem_DebugRing {
    JSL $@debug_menu_core.debug_menu_core
    JSL $@vram_buffer_clear.ClearBg3TilemapBuffer_PreserveHud
    SEP #$20
    LDA #$0F
    STA $INIDISP
    LDA #$01
    TSB $displayModeFlags
    REP #$20
    RTS
}
