; ==============================================================================
; IncaStatueTiles - the tile checks of the two Inca statues
; ==============================================================================
; What it does: On a wrong tile, the use of an Inca statue goes to the start of the
;   check for the other mantel, and the second X tile of that mantel gives the
;   "shape does not match" message too.
; Vanilla behavior: The branches skip the Y test of the other mantel, and a branch
;   to the next instruction makes the test of the second X tile do nothing.
; Hooks (overrides): 6 places, as label#offset/length (hex) or label! for a whole string.
; ==============================================================================

---------------------------------------------

item_use_system.UseItem_IncaStatueA#13 { BNE UseItem_IncaStatueA_CheckAlt } ;was BNE loc_0386EA
item_use_system.loc_0386A6#B { BNE UseItem_IncaStatueA_CheckAlt } ;was BNE loc_0386EA
item_use_system.loc_0386F5#3 { BEQ UseItem_IncaStatueA_Mismatch } ;was BNE loc_0386FA
item_use_system.UseItem_IncaStatueB#13 { BNE UseItem_IncaStatueB_CheckAlt } ;was BNE loc_038800
item_use_system.loc_0387BC#B { BNE UseItem_IncaStatueB_CheckAlt } ;was BNE loc_038800
item_use_system.loc_038800#B { BEQ UseItem_IncaStatueB_Mismatch } ;was BNE loc_03880D
