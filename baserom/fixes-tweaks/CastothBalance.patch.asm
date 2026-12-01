; Both Castoth fights share the vulnerable phase and use the same hand stats.
; Set hand HP locally because another actor also uses that stats row.
?BANK 0A
?INCLUDE 'ir29_castoth'
?INCLUDE 'enemy_stats_table'
?INCLUDE 'camera_drift'

!castothHandHp                  0006

; $24 is the attack controller's local sweep turn, initialized once per fight.
ir29_castoth.func_0A9EEB-= {
    STZ $24
}

ir29_castoth.code_0A9F37! {
    JSR $&CastothHorizontalSweepTurn
    BCS castoth_top_right_sweep
    JMP $&CastothSkipHorizontalSweep
  castoth_top_right_sweep:
    LDA #$0008
    STA $14
    LDA #$003A
    STA $16
    JMP $&CastothSweepRight
}

ir29_castoth.code_0A9F5B! {
    JSR $&CastothHorizontalSweepTurn
    BCS castoth_top_left_sweep
    JMP $&CastothSkipHorizontalSweep
  castoth_top_left_sweep:
    LDA #$00F0
    STA $14
    LDA #$003A
    STA $16
    COP [StageSpriteLoop] ( #27, #06 )
    COP [AnimLoop]
    COP [LoopStart] ( #10 )
    COP [SpawnAfterFlags] ( @code_0A9FD3, #$0200 )
    COP [StageSpriteMoveX] ( #27, #08 )
    COP [AnimOnce]
    COP [LoopEnd]
    COP [RestoreSavedPtr]
}

ir29_castoth.code_0A9FAA! {
    JSR $&CastothHorizontalSweepTurn
    BCS castoth_bottom_sweep
    JMP $&CastothSkipHorizontalSweep
  castoth_bottom_sweep:
    LDA #$2000
    TRB $10
    LDA #$0008
    STA $14
    LDA #$00B6
    STA $16
    JMP $&CastothSweepRight
}

CastothSweepRight {
    COP [StageSpriteLoop] ( #27, #06 )
    COP [AnimLoop]
    COP [LoopStart] ( #10 )
    COP [SpawnAfterFlags] ( @code_0A9FD3, #$0200 )
    COP [StageSpriteMoveX] ( #27, #07 )
    COP [AnimOnce]
    COP [LoopEnd]
    COP [RestoreSavedPtr]
}

CastothHorizontalSweepTurn {
    LDA $24
    EOR #$0001
    STA $24
    LSR
    RTS
}

CastothSkipHorizontalSweep {
    ; Keep the usual wind-up and sweep duration so the controller cannot
    ; immediately select another sweep while the player stays in its lane.
    LDA #$2000
    TSB $10
    COP [StageSpriteLoop] ( #27, #06 )
    COP [AnimLoop]
    COP [LoopStart] ( #10 )
    COP [StageSpriteFrame] ( #27 )
    COP [AnimOnce]
    COP [LoopEnd]
    COP [RestoreSavedPtr]
}

ir29_castoth.func_0A9BC2! {
    LDA #$0200
    TRB $10
    COP [StageSpriteFrame] ( #29 )
    COP [AnimOnce]
    COP [SpawnListAppend] ( @func_0A9C17, #00, #00, #$2000 )
    COP [WaitWord] ( #$00D1 ) ; Extra 60 ticks at the start of the damage window.
    COP [SpawnAfterMarked] ( @code_0A9D64, #$0302 )
    COP [WaitWord] ( #$0095 )
    COP [CallNear] ( &func_0A9D25 )
    LDA #$0003
    STA $00F2
    LDA #$0200
    TSB $10
    STZ $00F0
}

ir29_castoth.code_0A9BF6! {
    COP [CallNear] ( &CastothPollHands )
    LDA $00F0
    CMP #$0003
    BEQ func_0A9BC2
    COP [SpawnAfterMarked] ( @code_0A9D64, #$0302 )
    COP [CallNear] ( &CastothPollHands )
    LDA $00F0
    CMP #$0003
    BEQ func_0A9BC2
    BRA code_0A9BF6
}

CastothPollHands {
    ; Each WaitByte yields 5 ticks and each non-final LoopEnd yields 1.
    ; 45 waits plus 44 loop yields and a final tick preserve the 270-tick timeout.
    COP [LoopStart] ( #2D )
    LDA $00F0
    CMP #$0003
    BEQ castoth_poll_return
    COP [WaitByte] ( #04 )
    COP [LoopEnd]
    COP [WaitByte] ( #00 )
  castoth_poll_return:
    COP [RestoreSavedPtr]
}

ir29_castoth.code_0A9A76! {
    COP [NudgePosition] ( #08, #00 )
    COP [ToggleHMirror]
    LDA #$8023
    TSB $12
    COP [SetSpritePriority] ( #30 )

  ir29_castoth.loc_0A9A84!:
    LDA #$&enemy_stats_table+190
    STA $statsPtr, X
    LDA #$castothHandHp
    STA $currentHp, X
    STA $orbitAngle, X ; Restored to currentHp when the hand respawns.
    COP [StageSpriteFrame] ( #06 )
    COP [AnimOnce]
    LDA $14
    STA $7F100C, X
    LDA $16
    STA $7F100E, X
    COP [SetEntryHere]
    LDA $playerFlags
    BIT #$0800
    BNE loc_0A9AB8
    JMP $&code_0AA1D3

  ir29_castoth.loc_0A9AB8!:
    RTL
}

ir29_castoth.code_0AA177! {
    COP [NudgePosition] ( #08, #00 )
    COP [ToggleHMirror]
    LDA #$8023
    TSB $12
    COP [SetSpritePriority] ( #20 )

  ir29_castoth.loc_0AA185!:
    LDA #$&enemy_stats_table+190
    STA $statsPtr, X
    LDA #$castothHandHp
    STA $currentHp, X
    STA $orbitAngle, X ; Restored to currentHp when the hand respawns.
    COP [StageSpriteMoveY] ( #03, #02 )
    COP [AnimOnce]
    COP [StageSpriteFrame] ( #04 )
    COP [AnimOnce]
    COP [SetSpritePriority] ( #30 )
    COP [StageSpriteFrame] ( #05 )
    COP [AnimOnce]
    COP [PlaySoundBoth] ( #$1515 )
    COP [SpawnListAppend] ( @camera_drift.CameraDriftPatterned, #00, #00, #$2000 )
    COP [ClearPriorityMin]
    COP [StageSpriteFrame] ( #06 )
    COP [AnimOnce]
    LDA #$0101
    TRB $10
    LDA $14
    STA $7F100C, X
    LDA $16
    STA $7F100E, X
}
