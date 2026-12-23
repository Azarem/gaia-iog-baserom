; Credits NPC group E — final farewell characters (~59 lines).
; 
; Last batch of NPCs. The Tower of Babel and ending-specific
; characters.
---------------------------------------------

?INCLUDE 'CreditPositionLookup'

!actorLimitThreshold            00E4

---------------------------------------------

sF7_actor_09E607 [
  actor-def < #00, #00, #18, {

  code_09E60A:
    COP [SpawnBefore] ( @func_09E5DE )
} >
]

code_09E60F {
    COP [SetEntryHere]
    RTL 
}

code_09E612 {
    LDA #$0035
    JSR $&CreditPositionLookup

  loc_09E618:
    COP [StageSpriteMoveX] ( #02, #12 )
    COP [AnimOnce]
    BRA loc_09E618
}

code_09E620 {
    COP [StageSpriteMoveX] ( #02, #11 )
    COP [AnimOnce]
    BRA code_09E620
}

code_09E628 {
    COP [StageSpriteFrame] ( #02 )
    COP [AnimOnce]
    BRA code_09E628
}
---------------------------------------------

func_09E5DE {
    LDA $actorLimitThreshold
    BPL loc_09E5E4
    RTL 

  loc_09E5E4:
    COP [HaltIfMaxFrames] ( #$0564 )
    COP [SetLinkedEntryPtr] ( &code_09E612 )
    COP [HaltIfMaxFrames] ( #$0624 )
    COP [SetLinkedEntryPtr] ( &code_09E628 )
    COP [HaltIfMaxFrames] ( #$099C )
    COP [SetLinkedEntryPtr] ( &code_09E620 )
    COP [HaltIfMaxFrames] ( #$0A74 )
    COP [SetLinkedEntryPtr] ( &code_09E60F )
    COP [SetEntryHere]
    RTL 
}