; ==============================================================================
; SceneScripts - small changes to scene scripts
; ==============================================================================
; What it does:
;   sEA_solid_arm      the music starts before the wait, and the wait is one op
;   btE1_comet_soon    other colour range for the vampire palette
;   na49_lily          two walk steps use the next movement index
;   sc01_fisherman     random threshold #$00F0
;   pyD7_sliding_wall  the wall moves two steps per pass
; Vanilla behavior: The old values are given at the end of the lines.
; Hooks (overrides): 10 places, as label#offset/length (hex) or label! for a whole string.
; ==============================================================================

---------------------------------------------

sEA_solid_arm.code_08F70C#38/3 { }                           ;was COP [WaitByte] ( #27 )
sEA_solid_arm.code_08F70C#3E/3 { COP [WaitWord] ( #$0120 ) } ;was COP [WaitByte] ( #B3 )
sEA_solid_arm.loc_08FA06#6/3 { }                             ;was COP [WaitByte] ( #77 )
sEA_solid_arm.loc_08FA06#C/3 { COP [WaitWord] ( #$0120 ) }   ;was COP [WaitByte] ( #B3 )

btE1_comet_soon.code_099641#32 { COP [CopyPalette] ( @pal_vampires, #10, #B0, #40 ) } ;was COP [CopyPalette] ( @pal_vampires, #00, #A0, #50 )

na49_lily.code_05DD3F#3A { COP [StageSpriteLoopMoveX] ( #28, #04, #12 ) } ;was COP [StageSpriteLoopMoveX] ( #28, #03, #12 )
na49_lily.code_05DD3F#4E { COP [StageSpriteLoopMoveX] ( #29, #03, #11 ) } ;was COP [StageSpriteLoopMoveX] ( #29, #02, #11 )

sc01_fisherman.code_048372#7 { CMP #$00F0 }                  ;was CMP #$00F8

pyD7_sliding_wall.code_08C549#1A/0 {
    DEC
    STA $0026, Y
    DEC $26
    BEQ loc_08C575
}
pyD7_sliding_wall.loc_08C564#10/0 {
    INC
    STA $0026, Y
    DEC $26
    BEQ loc_08C575
}
