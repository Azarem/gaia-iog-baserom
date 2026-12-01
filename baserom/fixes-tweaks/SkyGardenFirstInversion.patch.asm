?INCLUDE 'player_transition_handlers'

; The first Sky Garden landing plays the thought after the landing animation.
; Saved event flag $01F8 is separate from the Pyramid's flag $F3.
; Offset $70 is the LDA/TSB pair that restores collision-aware movement.
player_transition_handlers.PlayerSkyGardenJumpLanding#70 {
    JML $@SkyGardenFirstInversion
    NOP
}

SkyGardenFirstInversion {
    COP [BranchOnFlagWord] ( #$01F8, #01, &SkyGardenResumeLanding )
    COP [PrintDialogString] ( &SkyGardenGravityThought )
    COP [SetFlagWord] ( #$01F8 )

  SkyGardenResumeLanding:
    LDA #$0008
    TSB $10
    JML $@PlayerSkyGardenJumpLanding+75
}

SkyGardenGravityThought `[CLD][BOR:3][DLG:3,11][SIZ:D,4][PRT:@CastleV051Thought][DLY:0](I didn't entirely follow[N]when Neil tried to explain[N]gravity to me[AD][WAI][N]But I'm pretty sure this[N]isn't right.)[END]`
