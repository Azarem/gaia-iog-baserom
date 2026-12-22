; Mystic Ball enemy — floating magical sphere in the Pyramid.
; 
; Hovering enemy (~257 lines) that orbits through rooms and
; fires energy projectiles. When defeated, can trigger a
; field reveal effect if deathActionIdx is set. Uses movement
; patterns with direction switching on wall collision.
---------------------------------------------

?INCLUDE 'field_reveal_object'
?INCLUDE 'flag_helpers'
?INCLUDE 'sg_bird_flight_patterns'
?INCLUDE 'SpawnFieldRevealEffect'
?INCLUDE 'spriteset_pickups_effects'
?INCLUDE 'StandardEnemyDefeatHandler'

!enemiesRemaining               0AEC
!enemiesRemainingBcd            0AEE
!orbitAngle                     7F0010
!deathActionIdx                 7F0024
!extendedFlags                  7F002A
!moveScratch1                   7F002C
!moveScratch2                   7F002E

---------------------------------------------

pyCC_mystic_ball [
  actor-def < #0F, #00, #00, {

  code_0BC5A6:
    COP [SetDeathCallback] ( @code_0BC6E7 )
    LDA #$0010
    TSB $12

  loc_0BC5B0:
    COP [WaitWhileOffscreen] ( #07 )
} >
]

code_0BC5B3 {
    LDA $10
    BIT #$4000
    BNE loc_0BC5B0
    COP [SetSavedPtr] ( &code_0BC5C8 )
    COP [BranchOnPlayerY] ( #$0018, &code_0BC5C8, &code_0BC655, &code_0BC5C8 )
}

code_0BC5C8 {
    COP [SetEntryHereAndYield]
    COP [BranchIfSolidWest] ( &code_0BC5D9 )
    COP [StageSpriteMoveX] ( #0F, #12 )
    COP [AnimOnce]
    BRA code_0BC5B3

  loc_0BC5D6:
    COP [WaitWhileOffscreen] ( #07 )
}

code_0BC5D9 {
    LDA $10
    BIT #$4000
    BNE loc_0BC5D6
    COP [SetSavedPtr] ( &code_0BC5EE )
    COP [BranchOnPlayerY] ( #$0018, &code_0BC5EE, &code_0BC655, &code_0BC5EE )
}

code_0BC5EE {
    COP [SetEntryHereAndYield]
    COP [BranchIfSolidEast] ( &code_0BC5B3 )
    COP [StageSpriteMoveX] ( #0F, #11 )
    COP [AnimOnce]
    BRA code_0BC5D9
}

pyCC_mystic_ball2 [
  actor-def < #0F, #00, #00, {

  code_0BC5FF:
    COP [SetDeathCallback] ( @code_0BC6E7 )
    LDA #$0010
    TSB $12

  loc_0BC609:
    COP [WaitWhileOffscreen] ( #07 )
} >
]

code_0BC60C {
    LDA $10
    BIT #$4000
    BNE loc_0BC609
    COP [SetSavedPtr] ( &code_0BC621 )
    COP [BranchOnPlayerY] ( #$0018, &code_0BC621, &code_0BC655, &code_0BC621 )
}

code_0BC621 {
    COP [SetEntryHereAndYield]
    COP [BranchIfSolidNorth] ( &code_0BC632 )
    COP [StageSpriteMoveY] ( #0F, #12 )
    COP [AnimOnce]
    BRA code_0BC60C

  loc_0BC62F:
    COP [WaitWhileOffscreen] ( #07 )
}

code_0BC632 {
    LDA $10
    BIT #$4000
    BNE loc_0BC62F
    COP [SetSavedPtr] ( &code_0BC647 )
    COP [BranchOnPlayerY] ( #$0018, &code_0BC647, &code_0BC655, &code_0BC647 )
}

code_0BC647 {
    COP [SetEntryHereAndYield]
    COP [BranchIfSolidSouth] ( &code_0BC60C )
    COP [StageSpriteMoveY] ( #0F, #11 )
    COP [AnimOnce]
    BRA code_0BC632
}

code_0BC655 {
    COP [BranchOnPlayerX] ( #$0000, &code_0BC6BF, &code_0BC6BF, &code_0BC697 )
}

pyCC_mystic_ball3 [
  actor-def < #0F, #00, #00, {

  code_0BC662:
    COP [SetDeathCallback] ( @code_0BC6E7 )
    LDA #$0010
    TSB $12

  loc_0BC66C:
    COP [SetSavedPtr] ( &code_0BC67A )
    COP [BranchOnPlayerY] ( #$0010, &code_0BC67A, &code_0BC681, &code_0BC67A )
} >
]

code_0BC67A {
    COP [StageSpriteFrame] ( #0F )
    COP [AnimOnce]
    BRA loc_0BC66C
}

code_0BC681 {
    COP [CardinalToPlayer]
    AND #$0003
    STA $0000
    COP [SwitchCase] ( #$0000, &code_list_0BC68F )
}

code_list_0BC68F [
  &code_0BC67A   ;00
  &code_0BC697   ;01
  &code_0BC67A   ;02
  &code_0BC6BF   ;03
]

code_0BC697 {
    COP [LoopStart] ( #05 )
    COP [SpawnAfterOffsetFlags] ( @code_0BC70D, #$000A, #$FFF6, #$0300 )
    COP [RngByte]
    AND #$000F
    STA $08
    COP [SetEntryHereAndYield]
    COP [LoopEnd]
    COP [SpawnAfterOffsetFlags] ( @sg_bird_flight_patterns.code_0ADAB5, #$000A, #$FFF6, #$2200 )
    COP [SetEntryHereAndYield]
    COP [RestoreSavedPtr]
}

code_0BC6BF {
    COP [LoopStart] ( #05 )
    COP [SpawnAfterOffsetFlags] ( @code_0BC70D, #$FFF6, #$FFF6, #$0300 )
    COP [RngByte]
    AND #$000F
    STA $08
    COP [SetEntryHereAndYield]
    COP [LoopEnd]
    COP [SpawnAfterOffsetFlags] ( @sg_bird_flight_patterns.code_0ADAA0, #$FFF6, #$FFF6, #$2200 )
    COP [SetEntryHereAndYield]
    COP [RestoreSavedPtr]
}

code_0BC6E7 {
    COP [StageSpriteFrame] ( #19 )
    COP [AnimOnce]
    LDA $enemiesRemaining
    CMP #$0001
    BNE loc_0BC6F9
    COP [JumpFar] ( @StandardEnemyDefeatHandler )

  loc_0BC6F9:
    COP [CallNear] ( &code_0BC738 )
    COP [SpawnAfterFlags] ( @field_reveal_object, #$0020 )
    LDA $orbitAngle, X
    STA $0026, Y
    COP [Die]
}

code_0BC70D {
    COP [SetMetasprite] ( @spriteset_pickups_effects )
    COP [RngByte]
    AND #$0007
    SEC 
    SBC #$0003
    CLC 
    ADC $16
    STA $16
    LDA $0410
    LSR 
    LSR 
    AND #$0007
    SEC 
    SBC #$0003
    CLC 
    ADC $14
    STA $14
    COP [StageSpriteFrame] ( #02 )
    COP [AnimOnce]
    COP [Die]
}

code_0BC738 {
    COP [PlaySoundCh1] ( #06 )
    SED 
    LDA $enemiesRemainingBcd
    SEC 
    SBC #$0001
    STA $enemiesRemainingBcd
    CLD 
    LDA $enemiesRemaining
    DEC 
    STA $enemiesRemaining
    STA $orbitAngle, X
    COP [StageMoveXY] ( #00, #00 )
    LDA #$0000
    STA $moveScratch1, X
    STA $moveScratch2, X
    COP [SetDungeonKillFlag]
    LDA $extendedFlags, X
    BIT #$0008
    BEQ loc_0BC76E
    COP [ClearSolidHere]

  loc_0BC76E:
    LDA $deathActionIdx, X
    BEQ loc_0BC796
    JSL $@flag_helpers.TestFlag_0100
    BCS loc_0BC796
    LDA $deathActionIdx, X
    JSL $@flag_helpers.SetFlag_0100
    COP [SpawnListAppend] ( @SpawnFieldRevealEffect, #00, #00, #$0342 )
    PHX 
    LDA $deathActionIdx, X
    TYX 
    STA $deathActionIdx, X
    PLX 

  loc_0BC796:
    COP [RestoreSavedPtr]
}