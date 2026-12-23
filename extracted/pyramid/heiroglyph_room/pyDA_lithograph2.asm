; Lithograph 2 in the hieroglyph room — removable panel.
; 
; Second hieroglyph wall panel. Same mechanics as lithograph1:
; interactable, removable, part of the 6-piece hieroglyph
; collection puzzle.
---------------------------------------------

?BANK 08

?INCLUDE 'pyDA_lithograph1'

!displayModeFlags               09EC

---------------------------------------------

pyDA_lithograph2 [
  actor-def < #00, #00, #30, {

  code_08C84F:
    COP [BranchOnFlagByte] ( #C3, #01, &code_08C866 )
    LDA #$0200
    TSB $12
    COP [NudgePosition] ( #00, #02 )
    COP [SetInteractHandler] ( &code_08C86D )
    COP [WaitOnFlagByte] ( #C3, #01 )
} >
]

code_08C866 {
    COP [StageBgChange] ( #95 )
    COP [ApplyBgChange]
    COP [Die]
}

code_08C86D {
    COP [BranchOnFlagByte] ( #C3, #01, &code_08C88B )
    COP [PrintDialogString] ( &dialogstring_08C88C )
    COP [GiveItem] ( #1F, &pyDA_lithograph1.pyDA_lithograph_full )
    COP [SetFlagByte] ( #C3 )
    LDA #$0080
    TSB $displayModeFlags
    COP [MusicAndText] ( #17, @pyDA_lithograph1.dialogstring_08C831 )
}

code_08C88B {
    RTL 
}

dialogstring_08C88C `[DEF][TPL:0]There's a lithograph on[N]this wall. I heard in[N]Dao that it's[N]a hieroglyph...[FIN]Let's try to remove[N]the lithograph.[PAL:0][FIN]`