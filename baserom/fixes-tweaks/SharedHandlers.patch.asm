; ==============================================================================
; SharedHandlers - own copies of the small routines that several files share
; ==============================================================================
; What it does: Gives each file below its own copy of a routine that the ROM has only
;   once (a COP [Die] in most cases), sends its references there, and takes the bank
;   off all the files involved, so that the layout may place them in any bank.
; Vanilla behavior: The files share one routine through a 2-byte address, so they
;   have to stay in the same bank.
; Layout: name+ { } inserts nothing itself; the copy that follows it goes after that part.
; Needs @gaialabs/core 1.0.14 (?NOBANK, label#offset/length).
; ==============================================================================

?INCLUDE 'dm47_remus'
?INCLUDE 'dm47_sam'
?INCLUDE 'av6A_lance'
?INCLUDE 'av6A_neil'
?INCLUDE 'av6A_lily'
?INCLUDE 'av6A_kara'
?INCLUDE 'av6A_erik'
?INCLUDE 'eu9A_max'
?INCLUDE 'eu9A_rudy'
?INCLUDE 'mtA5_mushroom_drop_gate_a'
?INCLUDE 'mtA5_mushroom_drop_gate_b'
?INCLUDE 'nvAC_staring_man'
?INCLUDE 'btE3_kara'
?INCLUDE 'gw8A_sand_fanger'
?INCLUDE 'hardware_math'
?INCLUDE 'math_lookup_tables'

?NOBANK 'dm47_imas'
?NOBANK 'dm47_remus'
?NOBANK 'dm47_sam'
?NOBANK 'av69_lance'
?NOBANK 'av6A_lance'
?NOBANK 'av69_neil'
?NOBANK 'av6A_neil'
?NOBANK 'av69_lily'
?NOBANK 'av6A_lily'
?NOBANK 'av69_kara'
?NOBANK 'av6A_kara'
?NOBANK 'av69_erik'
?NOBANK 'av6A_erik'
?NOBANK 'eu9A_friezer'
?NOBANK 'eu9A_max'
?NOBANK 'eu9A_rudy'
?NOBANK 'mtA2_mushroom_drop_gate'
?NOBANK 'mtA5_mushroom_drop_gate_a'
?NOBANK 'mtA5_mushroom_drop_gate_b'
?NOBANK 'nvAC_hand_man'
?NOBANK 'nvAC_staring_man'
?NOBANK 'btDE_kara_missing'
?NOBANK 'btE3_kara'
?NOBANK 'mtA0_skulker'
?NOBANK 'gw8A_sand_fanger'

!orbitAngle                     7F0010
!orbitDiameter                  7F0012

---------------------------------------------

; dm47_remus
dm47_remus.code_05D15D#0 { COP [BranchOnFlagByte] ( #5E, #01, &dm47_remus_destroy ) } ;was &dm47_imas.dm47_imas_destroy
dm47_remus.dialogstring_05D1AE+ { }
dm47_remus_destroy { COP [Die] }

; dm47_sam
dm47_sam.code_05D226#0 { COP [BranchOnFlagByte] ( #5E, #01, &dm47_sam_destroy ) } ;was &dm47_imas.dm47_imas_destroy
dm47_sam.dialogstring_05D48E+ { }
dm47_sam_destroy { COP [Die] }

; av6A_lance
av6A_lance.code_06BBF2#0 { COP [BranchOnFlagByte] ( #8D, #01, &av6A_lance_destroy ) } ;was &av69_lance.av69_lance_destroy
av6A_lance.dialogstring_06BFBE+ { }
av6A_lance_destroy { COP [Die] }

; av6A_neil
av6A_neil.code_06C03B#0 { COP [BranchOnFlagByte] ( #8D, #01, &av6A_neil_destroy ) } ;was &av69_neil.av69_neil_destroy
av6A_neil.dialogstring_06C15C+ { }
av6A_neil_destroy { COP [Die] }

; av6A_lily
av6A_lily.code_06C291#0 { COP [BranchOnFlagByte] ( #8D, #01, &av6A_lily_destroy ) } ;was &av69_lily.av69_lily_destroy
av6A_lily.dialogstring_06C2F8+ { }
av6A_lily_destroy { COP [Die] }

; av6A_kara
av6A_kara.code_06C385#0 { COP [BranchOnFlagByte] ( #8D, #01, &av6A_kara_destroy ) } ;was &av69_kara.av69_kara_destroy
av6A_kara.code_06C3AC+ { }
av6A_kara_destroy { COP [Die] }

; av6A_erik
av6A_erik.code_06C4BC#0 { COP [BranchOnFlagByte] ( #8D, #01, &av6A_erik_destroy ) } ;was &av69_erik.av69_erik_destroy
av6A_erik.dialogstring_06C6A0+ { }
av6A_erik_destroy { COP [Die] }

; eu9A_max
eu9A_max.code_07E699#0 { COP [BranchOnFlagByte] ( #A7, #01, &eu9A_max_destroy ) } ;was &eu9A_friezer.eu9A_friezer_destroy
eu9A_max.dialogstring_07E6AD+ { }
eu9A_max_destroy { COP [Die] }

; eu9A_rudy
eu9A_rudy.code_07E716#0 { COP [BranchOnFlagByte] ( #A7, #01, &eu9A_rudy_destroy ) } ;was &eu9A_friezer.eu9A_friezer_destroy
eu9A_rudy.dialogstring_07E72A+ { }
eu9A_rudy_destroy { COP [Die] }

; mtA5_mushroom_drop_gate_a
mtA5_mushroom_drop_gate_a.code_07E846#0 { COP [BranchOnFlagWord] ( #$015F, #01, &f_mtA5_actor_07E843_destroy ) } ;was &mtA2_mushroom_drop_gate.f_mtA2_actor_07E7F0_destroy
f_mtA5_actor_07E843_destroy { COP [Die] }

; mtA5_mushroom_drop_gate_b
mtA5_mushroom_drop_gate_b.code_07E899#0 { COP [BranchOnFlagWord] ( #$0167, #01, &f_mtA5_actor_07E896_destroy ) } ;was &mtA2_mushroom_drop_gate.f_mtA2_actor_07E7F0_destroy
f_mtA5_actor_07E896_destroy { COP [Die] }

; nvAC_staring_man
nvAC_staring_man.code_08925F#0 { COP [BranchOnFlagByte] ( #AF, #00, &nvAC_staring_man2_destroy ) } ;was &nvAC_hand_man.nvAC_hand_man1_destroy
nvAC_staring_man2_destroy { COP [Die] }

; btE3_kara
btE3_kara.code_098518#0 { COP [BranchOnFlagByte] ( #D4, #01, &btE3_kara_destroy ) } ;was &btDE_kara_missing.btDE_kara_missing_destroy
btE3_kara.code_098518#E { JMP $&btE3_kara_destroy } ;was &btDE_kara_missing.btDE_kara_missing_destroy
btE3_kara.dialogstring_098577+ { }
btE3_kara_destroy { COP [Die] }

; gw8A_sand_fanger
gw8A_sand_fanger.code_0B8313#10 { JSR $&sub_0B9CE8 } ;was &mtA0_skulker.code_0B9CE8
gw8A_sand_fanger.code_0B8348#10 { JSR $&sub_0B9CE8 } ;was &mtA0_skulker.code_0B9CE8
gw8A_sand_fanger.loc_0B8BE5+ { }

sub_0B9CE8 {
    LDA $orbitAngle, X
    TAY 
    SEP #$20
    CLC 
    LDA $&math_lookup_tables.sine_table_8bit, Y
    BPL loc2_0B9CF9
    EOR #$FF
    INC 
    SEC 

  loc2_0B9CF9:
    XBA 
    LDA $orbitDiameter, X
    JSL $@hardware_math.Multiply8x8Unsigned
    REP #$20
    XBA 
    AND #$00FF
    BCC loc2_0B9D0E
    EOR #$FFFF
    INC 

  loc2_0B9D0E:
    RTS 
}
