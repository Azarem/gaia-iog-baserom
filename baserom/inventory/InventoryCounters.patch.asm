; ==============================================================================
; Inventory stack counters - OAM digits on item slots
; ==============================================================================
; What it does: Maps item IDs to herb/jewel/crystal byte counters and pushes
;   digit sprites into the direct-sprite ring when a slot holds a stackable type.
; Vanilla behavior: No per-slot quantity display on the inventory grid.
; Hooks (overrides): inventory_menu loc_02E63D (MarkDeath path), GridColumnPositions,
;   inventory_spritemap sprite_group_108BAA; sprite_composition direct-sprite
;   upload for scene $FF / inventory-sized buffers.
; Adds: InventoryCountersGetCount, CheckAndStore, GenerateSprite, push_number_sprite.
; Depends on: inventory_menu, inventory_mgmt.InventoryCheckAndStore, chunk_03BAE1.
; State: $0B55-$0B57 counts, $0AB4 slots, $00DA OAM write index, $7F1FC0 ring.
; Hazards/notes: GenerateSprite uses actor Y as TCD for $0014/$0016; scene $FF
;   uses smaller direct-sprite buffer ($1FC0 vs $0600).
; ==============================================================================

?BANK 02

!num_xoffset                      00
!num_yoffset                      F7
!scene_current                  0644
!inventory_slots                0AB4
!herb_count                     0B55
!herb_capacity                  0B5C  ; saved byte after the four relic flag bytes
!herb_refill_pending            0B5D  ; saved while an empty Herb stack has no free slot
!jewel_count                    0B56
!crystal_count                  0B57


----------------------------------------------

InventoryCountersGenerateSprite {
    ;LDA $7F0012, X
    CMP #$0002
    BCS $01
    RTS

    TXY
    SEP #$20
    PHA

    LDA $0014, Y
    CLC
    ADC #$num_xoffset
    STA $0000
    
    LDA $0016, Y
    CLC
    ADC #$num_yoffset
    STA $0001
    
    PLA
    CMP #$0A
    BCC icgs_single
    LDY #$0000

  icgs_multi_top:
    ;SEC
    SBC #$0A
    INY
    CMP #$0A
    BCS icgs_multi_top
    
    PHA
    TYA
    TXY
    JSR $&push_number_sprite
    LDA $0000
    CLC
    ADC #$04
    STA $0000
    PLA
    
  icgs_single:
    JSR $&push_number_sprite

    REP #$20
    TYX
    RTS
}

----------------------------------------------

push_number_sprite {
    LDX $00DA

    ORA #$80                   ;Bottom half
    STA $7F1FC2, X

    LDA $0000
    STA $7F1FC0, X

    LDA $0001
    STA $7F1FC1, X

    LDA #$21
    STA $7F1FC3, X

    INX
    INX
    INX
    INX
    STX $00DA
    RTS
}

---------------------------------------------

InventoryCountersAddressMap [
    #FF
    #01
    #FF
    #FF
    #FF
    #FF
    #00
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #02
    #FF
    #FF  ;10
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF  ;20
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF  ;30
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
    #FF
]

---------------------------------------------

InventoryCountersGetCount {
    PHX
    TAX
    LDA $@InventoryCountersAddressMap, X
    PLX
    BIT #$0080
    BEQ icgc_continue
    LDA #$0000
    RTS

  icgc_continue:
    AND #$00FF
    TAY
    LDA $herb_count, Y
    AND #$00FF
    RTS
}

---------------------------------------------

InventoryCountersCheckAndStore {
    PHX
    TAX
    LDA $@InventoryCountersAddressMap, X
    BPL iccas_get_count

    LDY #$0000
    TXA
    PLX
    CLC
    RTL
    
  icaas_inventory_full:
    LDY #$0001
    PLX
    CLC
    RTL

  iccas_get_count:
    CMP #$00                ; Counter index zero is Herb.
    BNE iccas_other_stack
    JSL $@NormalizeHerbCapacity
    JSL $@StoreOneHerb
    BCS icaas_inventory_full
    LDA $herb_capacity
    CMP #$FF
    BEQ iccas_herb_done
    INC $herb_capacity
  iccas_herb_done:
    LDY #$0000
    TXA
    PLX
    SEC
    RTL

  iccas_other_stack:
    TAY
    LDA $herb_count, Y
    BNE iccas_increment
    
    TXA
    JSL $@InventoryCheckAndStore
    BCS icaas_inventory_full
    LDA #$00

  iccas_increment:
    INC
    STA $herb_count, Y
    TXA
    PLX
    SEC
    RTL
}

---------------------------------------------
?INCLUDE 'inventory_menu'
?INCLUDE 'system_strings'
---------------------------------------------

;InventoryMenuInit! {
;    COP [88] ( @inventory_spritemap )
;    COP [BD] ( @consolestring_01E869 )
;    LDA #$1000
;    TSB $06EE
;    JSR generate_number_sprites
;    STZ $0AFA
;    LDA #$000F
;    STA $24
;}

inventory_menu.loc_02E63D! {
    ;JSR InventoryCountersGenerateSprites
    PHX 
    PHD 
    LDA $2C
    TAX 
    TCD 
    COP [MarkDeath]
    PLD 
    PLX 
    JMP $&ArrangeSourceReset
}

;loc_02E6FC! {
;    JSR InventoryCountersGenerateSprites
;    COP [PlaySoundCh2] ( #13 )
;    JMP $&DiscardGridReset
;}

;Enable direct sprites 
;loc_02EB22! {
;    LDA #$1000
;    TSB $06EE

;    LDA #$1000
;    TSB $10
;    LDA #$000F
;    STA $0000
;    LDA $7F0010, X
;    TAY 
;}

;Disable direct sprites for status menu
;loc_02EB4D! {
;    LDA #$1000
;    TRB $06EE

;    LDA #$1000
;    TRB $10
;    LDA #$000F
;    STA $0000
;    LDA $7F0010, X
;    TAY 
;}


---------------------------------------------
;Cursor positions

inventory_menu.GridColumnPositions! [
  screen-pos < #$004E, #$0030 >   ;00
  screen-pos < #$0066, #$0030 >   ;01
  screen-pos < #$007E, #$0030 >   ;02
  screen-pos < #$0096, #$0030 >   ;03
]

------------------------------------------------
?INCLUDE 'inventory_spritemap'
------------------------------------------------
;H-Mirror on the cursor

inventory_spritemap.sprite_group_108BAA! [
  sprite_group < #01, #0F, #18, #00, #F8, #F0, #01, #01, #F8, #10, #F0, #10, #01, [
    sprite_part < #01, #00, #00, #00, #08, #$46E5 >
  ] >
]

------------------------------------------------
?INCLUDE 'chunk_03BAE1'
------------------------------------------------
;Enable static sprites for scene FF with a different address and size

sprite_composition.loc_03C7F6! {
    LDA $scene_current
    CMP #$00FF
    BNE direct_sprite_large
    
    PEA #$0000
    BRA scene_check_next

  direct_sprite_large:
    PEA #$00AA

  scene_check_next:
    CMP #$00FE
    BEQ scene_addr_large
    CMP #$0090
    BCS scene_addr_small
    CMP #$008C
    BCS scene_addr_large
    BRA scene_addr_small
    
  scene_addr_large:
    LDX #$0600
    BRA scene_addr_next

  scene_addr_small:
    LDX #$1FC0

  scene_addr_next:
    LDY #$0422
    LDA $00DA
    BIT #$FE00
    BEQ loc_03C807
    LDA #$0200
}


sprite_composition.loc_03C807! {
    DEC 
    PHB 
    MVN #$00, #$7F
    PLB 

    LDY $00DA
    TYA
    LSR 
    LSR 
    LSR 
    LSR 
    STA $0E
    
    TYA
    LSR
    AND #$0006
    TAX

    SEP #$20

  sprite_composition.loc_03C821!:
    DEC $0E
    BMI loc_03C82D
    LDA $01, S
    STA ($06)
    INC $06
    BRA loc_03C821
}


sprite_composition.loc_03C82D! {
    LDA $01, S
    BEQ small_sprite_process
    LDA $@OamHiTableMasks, X
    STA $00
    BRA small_sprite_continue

  small_sprite_process:
    STZ $00

  small_sprite_continue:
    LDA $@OamHiTableMasks+1, X
    STA $0E
    REP #$20
    PLA
    RTS 
}

;loc_02E3AB+:
    ;JSR $&InventoryCountersGenerateSprites

; M=8. Seed the lower bound on older saves before a pickup or consumption.
NormalizeHerbCapacity {
    LDA $herb_count
    CMP $herb_capacity
    BCC herb_cap_ready
    STA $herb_capacity
  herb_cap_ready:
    RTL
}

; M=8. Carry clear on success. Only the first Herb needs a free slot.
; Natural pickups grow earned capacity in the caller; Gem only refills stock.
StoreOneHerb {
    LDA $herb_count
    CMP #$FF
    BEQ herb_store_done
    CMP #$00
    BNE herb_store_increment
    LDA #$06
    JSL $@InventoryCheckAndStore
    BCS herb_store_done
  herb_store_increment:
    INC $herb_count
    CLC
  herb_store_done:
    RTL
}

TryPendingHerbRefill {
    PHP
    SEP #$20
    PHA
    LDA $herb_refill_pending
    BEQ herb_refill_done
    LDA $herb_count
    BNE herb_refill_fill_stack
    JSL $@StoreOneHerb
    BCS herb_refill_done
  herb_refill_fill_stack:
    LDA $herb_capacity
    STA $herb_count
    STZ $herb_refill_pending
  herb_refill_done:
    PLA
    PLP
    RTL
}
