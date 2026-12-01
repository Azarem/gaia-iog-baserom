?BANK 2F
?INCLUDE 'event_blocks'

; ApplyAllEventBlocks walks all 256 flag bits, but event_block_table
; contains only $9E records. Higher flags can be set by unrelated scripts.
RejectInvalidEventBlockIndex {
    CMP #$009E
    BCS event_block_index_done
    ASL
    ASL
    ASL
    TAY
    STA $00A8
    CLC
  event_block_index_done:
    RTL
}

; Replace the seven-byte offset setup in place. Existing save states can
; hold live pointers into the code that follows this lookup.
event_blocks.LookupEventBlock#00 {
    JSL $@RejectInvalidEventBlockIndex
    BCS loc_02A3A6
    NOP
}
