?INCLUDE 'inventory_mgmt'

!inventorySlots         0AB4
!inventoryEquippedIndex 0AC4
!inventoryEquippedType  0AC6
!herbCount              0B55

; Replace slot X with item A. The three stackable items each own one counter.
DebugMenuReplaceInventoryItem {
    SEP #$20
    CMP $inventorySlots, X
    BEQ DebugItemEditDone
    PHA
    JSR $&DebugStackCounterIndex
    BCC DebugItemEditReplace
    JSL $@inventory_mgmt.CheckInventoryForItem
    BCS DebugItemEditReplace
    PLA
    BRA DebugItemEditDone

  DebugItemEditReplace:
    LDA $inventorySlots, X
    JSR $&DebugStackCounterIndex
    BCC DebugItemEditStore
    LDA #$00
    STA $herbCount, Y

  DebugItemEditStore:
    PLA
    STA $inventorySlots, X
    JSR $&DebugStackCounterIndex
    BCC DebugItemEditRefill
    LDA #$01
    STA $herbCount, Y
    CPY #$0000
    BNE DebugItemEditRefill
    JSL $@NormalizeHerbCapacity

  DebugItemEditRefill:
    JSL $@TryPendingHerbRefill
    REP #$20
    CPX $inventoryEquippedIndex
    BNE DebugItemEditDone
    STZ $inventoryEquippedType
    LDA #$FFFF
    STA $inventoryEquippedIndex
    LDA #$1000
    TRB $06EE

  DebugItemEditDone:
    REP #$20
    RTL
}

DebugStackCounterIndex {
    LDY #$0000
    CMP #$06
    BEQ DebugStackCounterFound
    INY
    CMP #$01
    BEQ DebugStackCounterFound
    INY
    CMP #$0E
    BEQ DebugStackCounterFound
    CLC
    RTS
  DebugStackCounterFound:
    SEC
    RTS
}
