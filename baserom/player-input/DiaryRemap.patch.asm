; ==============================================================================
; DiaryRemap - no temporary button remap in the erase prompt
; ==============================================================================
; What it does: Removes the code that swaps the B and Y remap words while the
;   erase prompt of the diary menu is open, and the code that restores them.
; Vanilla behavior: The prompt sets remapB = $4000 and remapY = 0, and both exits
;   write remapB = $8000 and remapY = $4000.
; Related: InputMasks.patch.asm, which sets the masks and defaults used instead.
; Hooks (overrides): 3 places, as label#offset/length (hex) or label! for a whole string.
; ==============================================================================

---------------------------------------------

sFA_diary_menu.DiaryEraseSlotConfirmUsed#47/9 { }            ;was LDA #$4000 / STA $remapB / STZ $remapY
sFA_diary_menu.DiaryEraseDecline#6/C { }                     ;was LDA #$8000 / STA $remapB / LDA #$4000 / STA $remapY
sFA_diary_menu.DiaryEraseExecute#0/C { }                     ;was LDA #$8000 / STA $remapB / LDA #$4000 / STA $remapY
