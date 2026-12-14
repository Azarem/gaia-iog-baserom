; ==============================================================================
; Inventory management extensions - give/remove items, counters, Auto-Jewels
; ==============================================================================
; What it does: Extends pickup and use so red jewels can auto-consume (options
;   bit at $0B3A:4), herbs/jewels/crystals use per-type counts ($0B55-$0B57),
;   and the jeweler can bulk-cash stored jewel count into BCD $0AB0.
; Vanilla behavior: GiveItemToPlayer scans 16 slots only; red jewel use removes
;   slot and spawns sparkle; jeweler scans slots for item $01 in a loop.
; Hooks (overrides): inventory_mgmt (give/remove/search), item_use_system (red
;   jewel use, RemoveEquippedItem), jeweler_gem (JewelerCountJewels + loop).
; Adds: InventoryCheckAndStore, AutoUseRedJewelHandler, inv_remove_stub (JSR).
; Depends on: InventoryCounters (JSL), KeyItemCheckAndStore, options_menu_core
;   OptionSettingPreset chain, chunk_03BAE1, jeweler_gem.
; State: $0AB0 jewels BCD, $0AB4 slots, $0AC4/$0AC6 equip, $0B55-$0B58 counts.
; Hazards/notes: GiveItemToPlayer uses PHP/SEP; jewel math uses SED; COP spawn
;   needs X=actor slot; loc_08CF74/84 stubs empty jeweler loop bodies.
; ==============================================================================

?BANK 03

?INCLUDE 'chunk_038000'
?INCLUDE 'chunk_03BAE1'
?INCLUDE 'jeweler_gem'

!player_actor                   09AA
!jewels_collected               0AB0
!inventory_slots                0AB4
!inventory_equipped_index       0AC4
!inventory_equipped_type        0AC6
;!page_2                         0B34  ;16 items per page

!state_1                        0B54
!herb_count                     0B55
!jewel_count                    0B56
!crystal_count                  0B57
!key_item_flags                 0B58

;Options menu setting (registry format: options_menu_core.asm)
;Storage: $0B3A bit 4 (set = Auto-Jewels off). Temp (TBL switch) word: $0BE4
!auto_jewels_setting            0B3A

AutoJewelsChoices [
  &auto_jewels_on
  &auto_jewels_off
]

auto_jewels_on  |On|
auto_jewels_off |Off|

optstr_auto_jewels |[PAL:0]Auto-Jewels[N] [PAL:14][TBL:@AutoJewelsChoices,BE4][PAL:0]|
optstr_auto_jewels_desc |[PAL:0][POS:96,5]Red Jewels are used[DBL]automatically when[DBL]they are picked up.|

------------------------------------------------
;Checks for an available inventory slot
;Assumes: M == 1, preserves A and X and Y
;Accepts: A = item ID
;Returns: carry set = no slot found

InventoryCheckAndStore {
    PHY
    PHA
    LDY #$0000

  icas_check_loop:
    LDA $inventory_slots, Y
    BEQ icas_check_found
    INY
    CPY #$0010
    BCC icas_check_loop

    PLA
    PLY
    SEC
    RTL
  
  icas_check_found:
    PLA
    STA $inventory_slots, Y
    PLY
    CLC
    RTL
}

------------------------------------------------

  inv_remove_stub:
    SEP #$20
    LDA $inventory_slots, X
    CMP #$01
    BEQ inv_remove_jewel
    CMP #$06
    BEQ inv_remove_herb
    CMP #$0E
    BEQ inv_remove_crystal
    BRA inv_remove_item

  inv_remove_jewel:
    SED
    REP #$20
    LDA $jewels_collected

  inv_add_jewel_count:
    CLC
    ADC #$0001 

    SEP #$20
    DEC $jewel_count
    BMI inv_remove_jewel_minus
    REP #$20
    BEQ inv_finish_jewel_item
    BRA inv_add_jewel_count

  inv_remove_jewel_minus:
    STZ $jewel_count
    REP #$20
   
  inv_finish_jewel_item:
    STA $jewels_collected
    CLD
    SEP #$20
    BRA inv_remove_item

  inv_remove_herb:
    DEC $herb_count
    BMI inv_remove_herb_minus
    BEQ inv_remove_item
    RTS

  inv_remove_herb_minus:
    STZ $herb_count
    BRA inv_remove_item
  
  inv_remove_crystal:
    DEC $crystal_count
    BMI inv_remove_crystal_minus
    BEQ inv_remove_item
    RTS

  inv_remove_crystal_minus:
    STZ $crystal_count

  inv_remove_item:
    STZ $inventory_slots, X
    CPX $inventory_equipped_index
    BNE inv_remove_finish
    REP #$20
    LDA #$0000
    STA $inventory_equipped_type
    DEC
    STA $inventory_equipped_index
    LDA #$1000
    TRB $06EE

  inv_remove_finish:
    RTS

------------------------------------------------
;Entry point for gem use (prevent increase, this is done elsewhere)
item_use_system.UseItem_RedJewel! {
    COP [PrintDialogString] ( &dialogstring_038517 )
    JSR $&RemoveEquippedItem
    BRA UseItem_SpawnSparkle

  UseItem_AddAndSpawn:
    SED 
    LDA $jewels_collected
    CLC 
    ADC #$0001
    STA $jewels_collected
    CLD 

  UseItem_SpawnSparkle:
    PHX 
    PHD 
    LDA $player_actor
    TCD 
    TAX 
    COP [SpawnListAppend] ( @code_038566, #00, #00, #$2000 )
    TYX 
    LDA #$0000
    STA $0012, X
    LDA #$3000
    STA $000E, X
    LDY $player_actor
    LDA $0014, Y
    STA $0014, X
    LDA $0016, Y
    STA $0016, X
    PLD 
    PLX 
    RTS 
}

---------------------------------------------
;Entry point for removing an item from the inventory upon use

item_use_system.RemoveEquippedItem! {
    PHX
    LDX $inventory_equipped_index
    JSR inv_remove_stub
    PLX
    REP #$20
    RTS
}

---------------------------------------------

AutoUseRedJewelHandler {
    CMP #$01
    BEQ aurjh_continue
    RTS

  aurjh_continue:
    PHA
    LDA $auto_jewels_setting
    AND #$10
    BNE aurjh_disabled
    PLA
    REP #$20
    JSR $&UseItem_AddAndSpawn
    PLA           ;Pull the last JSR from the stack
    LDA #$0001    ;Reset A to item ID
    SEP #$20
    JMP GiveItem_StoreInSlot+4

  aurjh_disabled:
    PLA           ;Restore the item ID and let it go to the inventory normally
    RTS
}

--------------------------------------------------
;Entry point for adding an item to the inventory

inventory_mgmt.GiveItemToPlayer! {
    PHP 
    SEP #$20
    BIT #$80
    BNE GiveItem_SpecialItem
    JSR $&AutoUseRedJewelHandler
    JSL $@KeyItemCheckAndStore
    BCC inv_give_item_normal
    JMP GiveItem_StoreInSlot+4

  inv_give_item_full:
    JMP GiveItem_InventoryFull+1
    
  inv_give_item_normal:
    CPY #$0001
    BEQ inv_give_item_full
    JSL $@InventoryCountersCheckAndStore
    BCC inv_give_item_continue
    JMP GiveItem_StoreInSlot+4

  inv_give_item_continue:
    CPY #$0001
    BEQ inv_give_item_full
    JSL $@InventoryCheckAndStore
    BCS inv_give_item_full
    JMP GiveItem_StoreInSlot+4

  inventory_mgmt.GiveItem_RegularSlotScan!:
  inventory_mgmt.GiveItem_SlotOccupied!:
}

---------------------------------------------
;Entry point for checking inventory for item

inventory_mgmt.CheckInventory_SlotScan! {
    CMP $inventory_slots, Y
    BEQ CheckInventory_Found
    INY 
    CPY #$0010
    BNE CheckInventory_SlotScan
    ;LDY #$0000

  ;inv_search_page2:
    ;CMP $page_2, Y
    ;BEQ code_03F0C7
    ;INY 
    ;CPY #$0010
    ;BNE inv_search_page2

    PLP 
    SEC 
    RTL 
}

---------------------------------------------
;Route COP item removal through common process

inventory_mgmt.RemoveItemFromInventory! {
    PHP
    SEP #$20
    CMP $inventoryEquippedType
    BNE rifi_normal
    LDY $inventoryEquippedIndex
    BRA RemoveItem_Match

  rifi_normal:
    LDY #$0000
}

inventory_mgmt.RemoveItem_Match! {
    PHX
    TYX
    JSR inv_remove_stub
    PLX
    REP #$20
}

-----------------------------------------
;Entry point for giving Jewels to Gem

jeweler_gem.JewelerCountJewels! {
    SEP #$20
    LDA #$00
    XBA
    LDA $jewel_count
    BEQ search_inventory
    STZ $jewel_count
    REP #$20
    STA $26
    SED
    LDA $0AB0

  search_add_top:
    CLC
    ADC #$0001
    DEC $26
    BEQ search_store_gems
    BRA search_add_top
  
  search_store_gems:
    STA $0AB0
    CLD
    SEP #$20

  search_inventory:
    LDA #$01
    LDY #$000F

  search_top_1:
    CMP $inventory_slots, Y
    BNE search_next_1
    PHA
    LDA #$00
    STA $inventory_slots, Y		
    PLA

  search_next_1:
    DEY
    BPL search_top_1
    ;LDY #$000F

  ;search_top_2:
    ;CMP $page_2, Y
    ;BNE search_next_2
    ;PHA
    ;LDA #$00
    ;STA $page_2, Y		
    ;PLA 

  ;search_next_2:
  ;  DEY
  ;  BPL search_top_2

    REP #$20
}

jeweler_gem.loc_08CF74! {
}

jeweler_gem.loc_08CF84! {
}

------------------------------------------------
;Registration of the Auto-Jewels setting (must stay after the overrides above)

OptionSettingPreset- [
  @optstr_auto_jewels       ;+00 render
  @optstr_auto_jewels_desc  ;+03 desc
  #$0BE4                    ;+06 temp
  #$0B3A                    ;+08 store
  #$0004                    ;+0A shift
  #$0001                    ;+0C mask
  #$0000                    ;+0E xor
  #$0002                    ;+10 count
  #$0000                    ;+12 load   (packed bits)
  #$0000                    ;+14 change
  #$0000                    ;+16 commit (packed bits)
]
