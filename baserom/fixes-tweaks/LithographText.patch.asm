; ==============================================================================
; LithographText - one copy of the lithograph text
; ==============================================================================
; What it does: Lets lithographs 2 to 6 print the text of lithograph 1, and drops
;   their own copies.
; Vanilla behavior: Each lithograph has its own copy of the same text.
; Hooks (overrides): 10 places, as label#offset/length (hex) or label! for a whole string.
; ==============================================================================

---------------------------------------------

pyDA_lithograph2.code_08C86D#6 { COP [PrintDialogString] ( &pyDA_lithograph1.dialogstring_08C7C9 ) } ;was COP [PrintDialogString] ( &dialogstring_08C88C )
pyDA_lithograph2.dialogstring_08C88C! { }

pyDA_lithograph3.code_08C915#6 { COP [PrintDialogString] ( &pyDA_lithograph1.dialogstring_08C7C9 ) } ;was COP [PrintDialogString] ( &dialogstring_08C934 )
pyDA_lithograph3.dialogstring_08C934! { }

pyDA_lithograph4.code_08C9BD#6 { COP [PrintDialogString] ( &pyDA_lithograph1.dialogstring_08C7C9 ) } ;was COP [PrintDialogString] ( &dialogstring_08C9DC )
pyDA_lithograph4.dialogstring_08C9DC! { }

pyDA_lithograph5.code_08CA65#6 { COP [PrintDialogString] ( &pyDA_lithograph1.dialogstring_08C7C9 ) } ;was COP [PrintDialogString] ( &dialogstring_08CA84 )
pyDA_lithograph5.dialogstring_08CA84! { }

pyDA_lithograph6.code_08CB0D#6 { COP [PrintDialogString] ( &pyDA_lithograph1.dialogstring_08C7C9 ) } ;was COP [PrintDialogString] ( &dialogstring_08CB2C )
pyDA_lithograph6.dialogstring_08CB2C! { }
