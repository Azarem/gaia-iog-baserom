?INCLUDE 'daC3_luggage_man'
?INCLUDE 'inventory_mgmt'

!displayModeFlags               09EC
!herbRefillPending              0B5D

daC3_luggage_man.loc_08B19B! {
    INY
    CPY #$0010
    BNE loc_08B193
    REP #$20

    ; Count at most one slot per outgoing item. Check capacity before
    ; removing anything so a failed handoff leaves the inventory intact.
    LDA #$0016            ; Lance's Letter
    JSL $@inventory_mgmt.CheckInventoryForItem
    BCS dao_luggage_check_will
    INC $0000

  dao_luggage_check_will:
    LDA #$0018            ; The Will
    JSL $@inventory_mgmt.CheckInventoryForItem
    BCS dao_luggage_check_capacity
    INC $0000

  dao_luggage_check_capacity:
    LDA $0000
    AND #$00FF
    CMP #$0002
    BCC loc_08B1C8

    ; Reserve these slots for both rewards before servicing any Herb refill.
    SEP #$20
    LDA $herbRefillPending
    PHA
    STZ $herbRefillPending
    REP #$20
    COP [RemoveItem] ( #16 )
    COP [RemoveItem] ( #18 )
    SEP #$20
    PLA
    STA $herbRefillPending
    REP #$20
    COP [GiveItem] ( #25, &code_08B1C7 )
    COP [GiveItem] ( #26, &code_08B1C7 )
    JSL $@TryPendingHerbRefill
    COP [SetFlagByte] ( #B8 )
    LDA #$0080
    TSB $displayModeFlags
    COP [MusicAndText] ( #17, @dialogstring_08B25A )
}
