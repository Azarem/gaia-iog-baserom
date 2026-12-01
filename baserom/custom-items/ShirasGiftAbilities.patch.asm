; Shira's Gift shortens Will's shared Psycho Dash / Spin Dash charge by 24 frames.
; Shira's Gift holds the fast Psycho Slider phase while Attack is held.
; Releasing Attack resumes the native deceleration. Collision can end the extension.

?BANK 02

?INCLUDE 'attack_ability_system'
?INCLUDE 'player_character'
?INCLUDE 'sprite_composition'

!shirasGiftEquippedItem 7E0AC6
!shirasGiftJoypadRaw    7E0660
!shirasGiftSlideFrameTimer 7F0016

attack_ability_system.WillAttackDispatch! {
    LDA #$0001
    TSB $playerFlags
    LDA #$0080
    TSB $joypadHeld
    LDA $characterForm
    BEQ loc_02B7F2
    JMP $&FreedanAttackDispatch

  attack_ability_system.loc_02B7F2!:
    LDA $abilityBitmask
    BIT #$0005
    BNE loc_02B7FB
    RTL

  attack_ability_system.loc_02B7FB!:
    COP [LoopStart] ( #28 )
    COP [BranchIfNotPressed] ( #$0081, &code_02B7BD )
    COP [LoopEnd]
    JSR $&SavePlayerPosition
    COP [SpawnListAppend] ( @WillAttackPaletteFX, #00, #00, #$2C00 )
    STY $22
    LDA $shirasGiftEquippedItem
    CMP #$002B
    BEQ ShirasGiftChargeTimer
    LDA #$0078
    BRA StoreWillChargeTimer

  ShirasGiftChargeTimer:
    LDA #$0060

  StoreWillChargeTimer:
    STA $24
    COP [SetEntryHere]
    JSR $&ValidateAttackContinue
    COP [BranchIfNotPressed] ( #$0081, &AttackCleanup )
    DEC $24
    BMI loc_02B829
    RTL

  attack_ability_system.loc_02B829!:
    LDA $abilityBitmask
    BIT #$0004
    BNE loc_02B83D
    COP [SetEntryHere]
    JSR $&ValidateAttackContinue
    COP [BranchIfNotPressed] ( #$0081, &LaunchPsychoDash )
    RTL

  attack_ability_system.loc_02B83D!:
    COP [SetEntryHere]
    JSR $&ValidateAttackContinue
    COP [BranchIfNotPressed] ( #$0081, &LaunchPsychoDash )
    JSR $&CheckAttackChargeable
    BCC loc_02B84E
    RTL

  attack_ability_system.loc_02B84E!:
    COP [BranchIfPressed] ( #$0030, &LaunchSpinDash )
    RTL
}

player_character.RunAttackNS! {
    LDA #$0001
    JSR $&attack_ability_system.LoadAbilityDamageA
    COP [SetPlayerSpriteDirect] ( #04 )
    LDA $playerSpeedNs
    BMI loc_02CC2E
    JSR $&RunAttackFlagSetup
    LDA #$0100
    TRB $10
    COP [StageSpriteFrame] ( #0C )
    COP [AnimOnce]
    STZ $playerSpeedNs
    COP [StageSpriteLoopMoveY] ( #0D, #02, #44 )
    COP [WaitForAnimFrame] ( #03 )
    JSR $&ShirasGiftSliderCanExtend
    BCC ShirasGiftSliderCoastSouth
    LDA $2E
    STA $24
    STZ $2E
    LDA $08
    INC
    STA $shirasGiftSlideFrameTimer, X

  ShirasGiftSliderMoveSouth:
    JSR $&ShirasGiftSliderAnimate
    LDA $16
    STA $26
    LDA #$0005
    STA $7F002E, X
    COP [WaitByte] ( #00 )
    LDA $16
    CMP $26
    BEQ ShirasGiftSliderFinishSouth
    LDA $10
    BIT #$0004
    BNE ShirasGiftSliderFinishSouth
    JSR $&ShirasGiftSliderCanExtend
    BCS ShirasGiftSliderMoveSouth
    LDA $24
    STA $2E
    JSR $&ShirasGiftSliderRestoreCoast

  ShirasGiftSliderCoastSouth:
    COP [SetEntryHereAndYield]
    COP [AnimLoop]

  ShirasGiftSliderFinishSouth:
    COP [StageSpriteFrame] ( #0E )
    COP [AnimOnce]
    JSR $&RunAttackCleanup
    COP [RestoreSavedPtr]

  player_character.loc_02CC2E!:
    JSR $&RunAttackFlagSetup
    COP [SetMoveNegateY] ( #01 )
    COP [StageSpriteFrame] ( #0F )
    COP [AnimOnce]
    STZ $playerSpeedNs
    LDA #$0100
    TRB $10
    COP [StageSpriteLoopMoveY] ( #10, #02, #44 )
    COP [WaitForAnimFrame] ( #03 )
    JSR $&ShirasGiftSliderCanExtend
    BCC ShirasGiftSliderCoastNorth
    LDA $2E
    STA $24
    STZ $2E
    LDA $08
    INC
    STA $shirasGiftSlideFrameTimer, X

  ShirasGiftSliderMoveNorth:
    JSR $&ShirasGiftSliderAnimate
    LDA $16
    STA $26
    LDA #$0005
    STA $7F002E, X
    COP [WaitByte] ( #00 )
    LDA $16
    CMP $26
    BEQ ShirasGiftSliderFinishNorth
    LDA $10
    BIT #$0004
    BNE ShirasGiftSliderFinishNorth
    JSR $&ShirasGiftSliderCanExtend
    BCS ShirasGiftSliderMoveNorth
    LDA $24
    STA $2E
    JSR $&ShirasGiftSliderRestoreCoast

  ShirasGiftSliderCoastNorth:
    COP [SetEntryHereAndYield]
    COP [AnimLoop]

  ShirasGiftSliderFinishNorth:
    COP [StageSpriteFrame] ( #11 )
    COP [AnimOnce]
    JSR $&RunAttackCleanup
    COP [RestoreSavedPtr]
}

player_character.RunAttackEW! {
    LDA #$0001
    JSR $&attack_ability_system.LoadAbilityDamageA
    COP [SetPlayerSpriteDirect] ( #04 )
    LDA $playerSpeedEw
    BPL loc_02CC84
    JSR $&RunAttackFlagSetup
    COP [SetMoveNegateX] ( #01 )
    COP [StageSpriteFrame] ( #12 )
    COP [AnimOnce]
    STZ $playerSpeedEw
    LDA #$0100
    TRB $10
    COP [StageSpriteLoopMoveX] ( #13, #02, #44 )
    COP [WaitForAnimFrame] ( #03 )
    JSR $&ShirasGiftSliderCanExtend
    BCC ShirasGiftSliderCoastWest
    LDA $2C
    STA $24
    STZ $2C
    LDA $08
    INC
    STA $shirasGiftSlideFrameTimer, X

  ShirasGiftSliderMoveWest:
    JSR $&ShirasGiftSliderAnimate
    LDA $14
    STA $26
    LDA #$0005
    STA $7F002C, X
    COP [WaitByte] ( #00 )
    LDA $14
    CMP $26
    BEQ ShirasGiftSliderFinishWest
    LDA $10
    BIT #$0004
    BNE ShirasGiftSliderFinishWest
    JSR $&ShirasGiftSliderCanExtend
    BCS ShirasGiftSliderMoveWest
    LDA $24
    STA $2C
    JSR $&ShirasGiftSliderRestoreCoast

  ShirasGiftSliderCoastWest:
    COP [SetEntryHereAndYield]
    COP [AnimLoop]

  ShirasGiftSliderFinishWest:
    COP [StageSpriteFrame] ( #14 )
    COP [AnimOnce]
    JSR $&RunAttackCleanup
    COP [RestoreSavedPtr]

  player_character.loc_02CC84!:
    JSR $&RunAttackFlagSetup
    COP [StageSpriteFrame] ( #15 )
    COP [AnimOnce]
    STZ $playerSpeedEw
    LDA #$0100
    TRB $10
    COP [StageSpriteLoopMoveX] ( #16, #02, #44 )
    COP [WaitForAnimFrame] ( #03 )
    JSR $&ShirasGiftSliderCanExtend
    BCC ShirasGiftSliderCoastEast
    LDA $2C
    STA $24
    STZ $2C
    LDA $08
    INC
    STA $shirasGiftSlideFrameTimer, X

  ShirasGiftSliderMoveEast:
    JSR $&ShirasGiftSliderAnimate
    LDA $14
    STA $26
    LDA #$0005
    STA $7F002C, X
    COP [WaitByte] ( #00 )
    LDA $14
    CMP $26
    BEQ ShirasGiftSliderFinishEast
    LDA $10
    BIT #$0004
    BNE ShirasGiftSliderFinishEast
    JSR $&ShirasGiftSliderCanExtend
    BCS ShirasGiftSliderMoveEast
    LDA $24
    STA $2C
    JSR $&ShirasGiftSliderRestoreCoast

  ShirasGiftSliderCoastEast:
    COP [SetEntryHereAndYield]
    COP [AnimLoop]

  ShirasGiftSliderFinishEast:
    COP [StageSpriteFrame] ( #17 )
    COP [AnimOnce]
    JSR $&RunAttackCleanup
    COP [RestoreSavedPtr]
}

; Animate the held slide while the movement script checks input each frame.
; During the extension the native repeat counter stores the frame hold.
ShirasGiftSliderAnimate {
    LDA $shirasGiftSlideFrameTimer, X
    DEC
    BPL ShirasGiftSliderStoreFrameTimer
    JSL $@sprite_composition.UpdateActorAnimation
    BCC ShirasGiftSliderReadFrameTimer
    JSL $@sprite_composition.UpdateActorAnimation

  ShirasGiftSliderReadFrameTimer:
    LDA $08

  ShirasGiftSliderStoreFrameTimer:
    STA $shirasGiftSlideFrameTimer, X
    RTS
}

; Resume at the third frame of the first native animation pass.
ShirasGiftSliderRestoreCoast {
    LDA #$0002
    STA $shirasGiftSlideFrameTimer, X
    STA $2A
    JSL $@sprite_composition.UpdateActorAnimation
    RTS
}

; Carry set while the gift is equipped, Attack is held, and no wall was hit.
ShirasGiftSliderCanExtend {
    LDA $10
    BIT #$0004
    BNE ShirasGiftSliderStop
    LDA $shirasGiftEquippedItem
    CMP #$002B
    BNE ShirasGiftSliderStop
    LDA $shirasGiftJoypadRaw
    BIT #$0080
    BEQ ShirasGiftSliderStop
    SEC
    RTS

  ShirasGiftSliderStop:
    CLC
    RTS
}
