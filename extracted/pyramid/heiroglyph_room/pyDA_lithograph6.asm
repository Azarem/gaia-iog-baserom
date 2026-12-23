; Lithograph 6 in the hieroglyph room.
; 
; Sixth and final hieroglyph panel. Completing all 6 opens
; a passage deeper into the Pyramid.
---------------------------------------------

?BANK 08

?INCLUDE 'pyDA_lithograph1'

!displayModeFlags               09EC

---------------------------------------------

pyDA_lithograph6 [
  actor-def < #00, #00, #30, {

  code_08CAEF:
    COP [BranchOnFlagByte] ( #C7, #01, &code_08CB06 )
    LDA #$0200
    TSB $12
    COP [NudgePosition] ( #00, #02 )
    COP [SetInteractHandler] ( &code_08CB0D )
    COP [WaitOnFlagByte] ( #C7, #01 )
} >
]

code_08CB06 {
    COP [StageBgChange] ( #99 )
    COP [ApplyBgChange]
    COP [Die]
}

code_08CB0D {
    COP [BranchOnFlagByte] ( #C7, #01, &code_08CB2B )
    COP [PrintDialogString] ( &dialogstring_08CB2C )
    COP [GiveItem] ( #23, &pyDA_lithograph1.pyDA_lithograph_full )
    COP [SetFlagByte] ( #C7 )
    LDA #$0080
    TSB $displayModeFlags
    COP [MusicAndText] ( #17, @pyDA_lithograph1.dialogstring_08C831 )
}

code_08CB2B {
    RTL 
}

dialogstring_08CB2C `[DEF][TPL:0]There's a lithograph on[N]this wall. I heard in[N]Dao that it's[N]a hieroglyph...[FIN]Let's try to remove[N]the lithograph.[PAL:0][FIN]`