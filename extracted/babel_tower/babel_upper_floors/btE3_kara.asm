; Kara in the Babel upper floors — concerned about the vampire woman.
; 
; NPC. Will: "Kara! Where did you go?!" Kara: "There was talk
; that the vampire woman had come..." Kara's reason for
; wandering off. Story continuity with the Mu vampires.
---------------------------------------------

?BANK 09

?INCLUDE 'btDE_kara_missing'
?INCLUDE 'EscortFollowPathTracker'

!joypadMaskStd                  065A
!orbitAngle                     7F0010
!orbitDiameter                  7F0012

---------------------------------------------

btE3_kara [
  actor-def < #1C, #00, #03, {

  code_098518:
    COP [BranchOnFlagByte] ( #D4, #01, &btDE_kara_missing.btDE_kara_missing_destroy )
    COP [BranchIfPlayerAt] ( #$0080, #$01A0, &code_098529 )
    JMP $&btDE_kara_missing.btDE_kara_missing_destroy
} >
]

code_098529 {
    COP [NudgePosition] ( #08, #00 )
    LDA #$CFF0
    TSB $joypadMaskStd
    COP [StageSpriteMoveX] ( #20, #12 )
    COP [AnimOnce]
    COP [StageSpriteFrame] ( #1C )
    COP [AnimOnce]
    COP [PrintDialogString] ( &dialogstring_098577 )
    LDA #$CFF0
    TRB $joypadMaskStd
    COP [SpawnAfterFlags] ( @EscortFollowPathTracker, #$2000 )
    TXA 
    TYX 
    TAY 
    LDA #$0004
    STA $orbitAngle, X
    LDA #$001A
    STA $orbitDiameter, X
    TXA 
    TYX 
    TAY 
    LDA #$1000
    TRB $10
    LDA #$0B00
    TSB $10
    COP [SetFlagByte] ( #D4 )
    COP [SetEntryHere]
    COP [SetEntryHere]
    COP [AnimOnce]
    RTL 
}

dialogstring_098577 `[TPL:A][TPL:0]Will: [N]Kara! [N]Where did you go?! [FIN][TPL:1]Kara: There was talk [N]that the vampire [N]woman had come... [FIN]They say that her body [N]is eternal... [FIN]They say that once the[N]comet is gone,[FIN]she'll be able to[N]rest in peace.[END]`