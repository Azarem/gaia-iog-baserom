
oakton_door [
  actor-def < #01, #00, #10, {

  OaktonDoorInit:
    COP [SetMetasprite] ( @spriteset_npc_props )
    COP [StageSpriteFrame] ( #01 )
    COP [AnimOnce]
    COP [MarkSolidHere]
    COP [BranchIfPlayerNear] ( #01, &OaktonDoorOpenIdle )
    COP [BranchOnFlagByte] ( #68, #00, &OaktonDoorLocked )
    COP [WaitWhileOffscreen] ( #0A )

  OaktonDoorProximityCheck:
    COP [BranchIfPlayerNear] ( #01, &OaktonDoorHoldUpLoop )
    RTL 
} >
]

OaktonDoorLocked {
    COP [SetEntryHere]
    RTL 
}

OaktonDoorHoldUpLoop {
    COP [LoopStart] ( #08 )
    COP [BranchIfPressed] ( #$0800, &OaktonDoorOpenSound )
    COP [JumpNextFrame] ( @OaktonDoorProximityCheck )
}

OaktonDoorOpenSound {
    COP [LoopEnd]
    COP [PlaySoundCh2] ( #0E )
}

OaktonDoorOpenIdle {
    COP [ClearSolidHere]
    COP [StageSpriteFrame] ( #00 )
    COP [AnimOnce]
    COP [SetEntryHere]
    RTL 
}
