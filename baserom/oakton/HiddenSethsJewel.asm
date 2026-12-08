
hidden_seths_jewel [
  actor-def < #00, #00, #30, {

    COP [BranchOnFlagByte] ( #E0, #01, &HiddenSethsJewelDestroy )
    COP [SpawnAfterOffset] ( @generic_sparkle, #$0000, #$FFFC )
    STY $26

  HiddenSethsJewelEntry:
    COP [SetInteractHandler] ( &HiddenSethsJewelInteract )
    COP [SetMetasprite] ( @spriteset_pickups_effects )
    COP [StageSprAndHitbox] ( #00 )
    COP [SetEntryHere]
    RTL 
    
} >
]

HiddenSethsJewelInteract {
    COP [GiveItem] ( #29, &HiddenSethsJewelInventoryFull )
    LDY $26
    LDA #$0001
    STA $0026, Y
    COP [PrintDialogString] ( &HiddenSethsJewelFoundString )
    COP [SetFlagByte] ( #E0 )
    
  HiddenSethsJewelDestroy:
    COP [Die]
}

HiddenSethsJewelInventoryFull {
    COP [PrintDialogString] ( &HiddenSethsJewelFullString )

  HiddenSethsJewelDone:
    RTL
}

HiddenSethsJewelFoundString `[DLG:3,11][SIZ:D,3]You found an odd Jewel![END]`

HiddenSethsJewelFullString `[DLG:3,11][SIZ:D,3]You found a Jewel but[N]your inventory is full.[END]`
