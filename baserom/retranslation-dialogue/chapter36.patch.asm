; GaiaLabs Retranslation and Gaia and Time ending, chapter 36.

?INCLUDE 'game_over_sequence'
game_over_sequence.dialogstring_00D848! `[BOR:4][DLG:3,13][SIZ:D,3][PRT:@RetranslationTheme4]Shadow: When I came to, I[N]was at a place that was[N]familiar to me…[END]`

?INCLUDE 'sE5_epilogue'
sE5_epilogue.dialogstring_0BD558! `[CLD][BOR:7][DLG:3,4][SIZ:D,2][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: What's that blue[N]star?[PAU:B4][CLD]`
sE5_epilogue.dialogstring_0BD5A0! `[CLD][BOR:4][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme23][SFX:0][DLY:6]Olman: Look closely, Will.[N]You've carried a map of[N]it all this way.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,1][PRT:@CastleV051Will][SFX:0][DLY:6]Will: That's Earth?[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,2][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: It's beautiful.[N]It looks lonely out there.[PAU:B4][CLD]`
sE5_epilogue.dialogstring_0BD70E! `[CLD][BOR:6][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme2][SFX:0][DLY:6]Mysterious voice: It can[N]look that way from far[N]enough away.[PAU:B4][CLD]`
sE5_epilogue.dialogstring_0BD740! `[CLD][BOR:3][DLG:3,4][SIZ:D,1][PRT:@CastleV051Will][SFX:0][DLY:6]Will: Mom[AD]?[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: On the raft, I kept[N]thinking Lilly and Lance[N]might be looking up at[N]the same stars.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme1][SFX:0][DLY:6]Can you imagine one of[N]them looking up and[N]seeing us?[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,2][PRT:@CastleV051Will][SFX:0][DLY:6]Will: I wish they could[N]see what we see.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,1][PRT:@CastleV051Will][SFX:0][DLY:6]Dad. The map's changing.[PAU:B4][CLD]`

?INCLUDE 's90_changed_world'
s90_changed_world.dialogstring_0BDED4! `[CLD][BOR:3][DLG:3,4][SIZ:D,2][PRT:@CastleV051Will][SFX:0][DLY:6]Will: Is that what Earth[N]will look like?[PAU:B4][CLD]`

?INCLUDE 'sE5_epilogue'
?INCLUDE 'SetPlayerIdleFacing'
!playerActor                    09AA
!playerFlags                    09AE

; After the world preview, keep the spirits present until the player chooses.
sE5_epilogue.code_0BD374! {
    COP [SpawnAfterAbsFlags] ( @code_0BD4F7, #$0078, #$0080, #$1800 )
    COP [SpawnAfterAbsFlags] ( @code_0BD4F7, #$0098, #$0080, #$1800 )
    COP [WaitByte] ( #B3 )
    COP [PrintDialogString] ( &dialogstring_0BD9FA )
    COP [StageSpriteFrame] ( #1D ) ; Kara faces east.
    COP [AnimOnce]
    COP [PrintDialogString] ( &EpilogueKaraFacesWill )
    LDA #$0002 ; Will faces west.
    JSL $@SetPlayerIdleFacing
    COP [SetEntryHereAndYield]
    COP [PrintDialogString] ( &EpilogueWillFacesKara )
    COP [StageSpriteFrame] ( #1B ) ; Kara faces north.
    LDA #$0001 ; Will faces north.
    JSL $@SetPlayerIdleFacing
    COP [AnimOnce]
}

EpilogueShowChoice {
    COP [PrintDialogString] ( &EpilogueChoiceText )
    COP [DialogueOptions] ( #02, #01, &EpilogueChoiceTable )
}

EpilogueChoiceTable [
    &EpilogueShowChoice
    &EpilogueFreeWorld
    &EpilogueStayTogether
]

EpilogueFreeWorld {
    COP [PrintDialogString] ( &EpilogueParentsFarewell )
    JMP $&EpilogueParentsDepart
}

EpilogueStayTogether {
    COP [SetFlagByte] ( #04 )
    LDY $playerActor
    SEP #$20
    LDA #$^EpilogueWillStepsCloser
    STA $0002, Y
    REP #$20
    LDA #$&EpilogueWillStepsCloser
    STA $0000, Y
    LDA #$0000
    STA $0008, Y
    LDA #$0800
    TSB $playerFlags
    COP [WaitOnFlagByte] ( #04, #00 )
    LDA #$0800
    TRB $playerFlags
    LDA #$0002 ; Will settles facing Kara.
    JSL $@SetPlayerIdleFacing
    COP [SetEntryHereAndYield]
    COP [PrintDialogString] ( &EpilogueWillChoosesToStay )
    COP [StageSpriteMoveX] ( #21, #13 ) ; Kara takes a small step east.
    COP [AnimOnce]
    COP [StageSpriteFrame] ( #1D )
    COP [AnimOnce]
    COP [PrintDialogString] ( &EpilogueKaraChoosesToStay )
    COP [StageSpriteFrame] ( #1B ) ; Both face Earth again.
    LDA #$0001
    JSL $@SetPlayerIdleFacing
    COP [SetFlagByte] ( #03 ) ; Cue the two spirits to depart.
    COP [AnimOnce]
    COP [WaitOnFlagByte] ( #03, #00 )
    COP [SetEntryHereAndYield] ; Let both spirits finish the shared departure.
    COP [WaitByte] ( #3B )
    COP [PrintDialogString] ( &EpilogueKaraFinalWords )

    LDY $playerActor
    LDA $0014, Y
    SEC
    SBC #$0008
    SBC $14
    BCC epilogueKaraSettled
    LSR ; Travel half the distance to the previous stopping point.
    BEQ epilogueKaraSettled
    STA $24 ; Frames remaining in the scoot.

  epilogueKaraScoot:
    INC $14
    COP [WaitByte] ( #01 )
    DEC $24
    BNE epilogueKaraScoot

  epilogueKaraSettled:
    COP [PrintDialogString] ( &EpilogueWillFinalWords )
    COP [SetEntryHere]
    RTL
}

EpilogueWillStepsCloser {
    COP [StagePlayerMoveX] ( #0A, #14 ) ; Westward walk at one pixel every four frames.
    COP [AnimOnce]
    COP [ClearFlagByte] ( #04 )
    COP [SetEntryHere]
    RTL
}

EpilogueChoiceText `[CLD][BOR:4][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme23][SFX:0][DLY:0]Olman: What will you do?[N][PAL:0] Free the world[N] Stay together`
EpilogueParentsFarewell `[CLD][BOR:4][DLG:3,4][SIZ:D,2][PRT:@RetranslationTheme23][SFX:0][DLY:6]Olman: We'll see you in[N]the new world, Will.[FIN][CLD][BOR:6][DLG:3,4][SIZ:D,1][PRT:@RetranslationTheme2][SFX:0][DLY:6]Shira: Both of us.[PAU:B4][CLD]`
EpilogueWillChoosesToStay `[CLD][BOR:3][DLG:3,4][SIZ:D,3][PRT:@CastleV051Will][SFX:0][DLY:6]Will: I want to stay.[N]Kara[AD] if you still[N]want to.[END]`
EpilogueKaraChoosesToStay `[CLD][BOR:7][DLG:3,4][SIZ:D,1][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: I do.[FIN][CLD][BOR:4][DLG:3,4][SIZ:D,2][PRT:@RetranslationTheme23][SFX:0][DLY:6]Olman: I understand,[N]Will.[END]`
EpilogueKaraFinalWords `[CLD][BOR:7][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: A world where no[N]one hurts.[N]Where no one dies.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,2][PRT:@RetranslationTheme1][SFX:0][DLY:6]And we have this view[AD][N]and each other. Forever.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme1][SFX:0][DLY:6]I don't want anything[N]more than this.[N]Just to be with you.[END]`
EpilogueWillFinalWords `[CLD][BOR:3][DLG:3,4][SIZ:D,2][PRT:@CastleV051Will][SFX:0][DLY:6]Will: This moment is[N]perfect.[END]`

sE5_epilogue.dialogstring_0BD9FA! `[CLD][BOR:4][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme23][SFX:0][DLY:6]Olman: You're seeing what[N]the Earth could become.[N]The comet shaped it for[N]ages.[FIN][CLD][BOR:4][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme23][SFX:0][DLY:6]With its hold broken,[N]the world can take a[N]shape of its own.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,2][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: What happens to us[N]if it does?[FIN][CLD][BOR:6][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme2][SFX:0][DLY:6]Shira: You'll both have[N]lives there. Different[N]homes, different[N]childhoods.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,2][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: Would I know Will[N]if I saw him?[FIN][CLD][BOR:6][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme2][SFX:0][DLY:6]Shira: You could pass[N]each other on the street[N]and remember nothing of[N]this.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,1][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: Do we have to go?[FIN][CLD][BOR:4][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme23][SFX:0][DLY:6]Olman: You can let the[N]Earth change and go with[N]it. Or you can hold on to[N]this moment.[FIN][CLD][BOR:4][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme23][SFX:0][DLY:6]The last of the comet's[N]light can keep you here,[N]just as you are.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,1][PRT:@CastleV051Will][SFX:0][DLY:6]Will: For how long?[FIN][CLD][BOR:4][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme23][SFX:0][DLY:6]Olman: Forever, if you[N]choose it. There would be[N]no pain here. Neither of[N]you would ever grow old.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,1][PRT:@CastleV051Will][SFX:0][DLY:6]Will: And the world?[FIN][CLD][BOR:4][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme23][SFX:0][DLY:6]Olman: It would stay as[N]it is, bound as it was[N]under the comet.[FIN][CLD][BOR:4][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme23][SFX:0][DLY:6]This time, your will[N]would hold it there.[N]No one would have to[N]suffer or die.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: So it's all or[N]nothing. Give up each[N]other and free everyone.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme1][SFX:0][DLY:6]Or save everyone, whether[N]they want to be saved or[N]not.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,2][PRT:@CastleV051Will][SFX:0][DLY:6]Will: I found you, Dad.[N]I found you and Mom.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@CastleV051Will][SFX:0][DLY:6]And after everything Kara[N]and I have been through[AD][N]would I even be me if I[N]didn't remember her?[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@CastleV051Will][SFX:0][DLY:6]Do I have to give you all[N]up again? Would Mom have[N]died in the new world[N]too?[FIN][CLD][BOR:6][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme2][SFX:0][DLY:6]Shira: There's no way of[N]knowing that. Freedom[N]means uncertainty.[END]`
EpilogueKaraFacesWill `[CLD][BOR:7][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: We've worked so[N]hard to set people free.[N]How did that come to[N]mean losing each other?[END]`
EpilogueWillFacesKara `[CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@CastleV051Will][SFX:0][DLY:6]Will: Kara[AD] I don't think[N]we can decide this by[N]guessing what everyone[N]else would want.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@CastleV051Will][SFX:0][DLY:6]We have to decide what[N]we can live with. I could[N]be happy here with you[N]forever.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: Could we live with[N]ourselves if we chose our[N]own happiness over letting[N]others choose?[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme1][SFX:0][DLY:6]Forgetting you might be[N]the only way I could[N]bear to lose you.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,2][PRT:@RetranslationTheme1][SFX:0][DLY:6]At least I wouldn't know[N]how much I missed you.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme1][SFX:0][DLY:6]Whatever you choose,[N]Will, I'm with you.[N]I love you.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme1][SFX:0][DLY:6]And somehow[AD] I know[N]that'll be true no matter[N]what.[END]`
sE5_epilogue.dialogstring_0BDC95! `[BOR:7][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: Will…[PAU:28] Come this way…[PAU:50][N]And show me your face[N]closely…[PAU:B4][CLR]I want it to be firmly[N]burned into my mind.[PAU:B4][CLR]Your eyes,[PAU:1E] your nose,[PAU:1E] your[N]mouth,[PAU:28] your hair,[PAU:1E] your[N]voice,[PAU:28] and even your[N]warmth…[PAU:B4][CLD]`
sE5_epilogue.dialogstring_0BDD34! `[BOR:3][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme0][SFX:0][DLY:6]Will: You don't have to[N]worry.[PAU:3C] Because I will[N]definitely find you.[PAU:B4][CLR]No matter how many years[N]it takes,[PAU:3C] even if a[N]hundred years,[PAU:1E] a thousand[N]years,[PAU:1E] I will come to meet[N]you again.[PAU:B4][CLR]So be at ease…[PAU:5A][N]And shut your eyes…[PAU:78][CLD]`
sE5_epilogue.dialogstring_0BDDE5! `[BOR:7][DLG:3,4][SIZ:D,1][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: Will…[PAU:78][CLD]`
sE5_epilogue.dialogstring_0BDE02! `[BOR:3][DLG:3,4][SIZ:D,2][PRT:@RetranslationTheme0][SFX:0][DLY:6]Will: Well, let's go.[N]To the Earth…[PAU:B4][CLD][BOR:7][DLG:3,4][SIZ:D,2][PRT:@RetranslationTheme1][SFX:0][DLY:6]Kara: Yeah…[PAU:B4][CLD]`

?INCLUDE 's89_new_babel'
s89_new_babel.dialogstring_0BE075! `[DLG:3,11][SIZ:D,4][SFX:0][DLY:8]The Earth wears a new[N]face, but beneath the[N]red sky it is as beautiful[N]as ever.[PAU:B4][CLR]Buildings rise where[N]forests once stood.[N]Traffic replaces rivers.[N]The cities teem with[N]smiles.[PAU:B4][CLR]Only the Earth seems[N]lonely.[PAU:B4][CLR]Tomorrow morning, Will[N]and Kara will begin their[N]new lives.[PAU:B4][CLR]The Tower of Babel of[N]1993 rises above the city,[N]as if it knows what lies[N]ahead for the Earth.[PAU:F0][CLD]`

?INCLUDE 'sF0_class_dismissed'
sF0_class_dismissed.dialogstring_09DD10! `[DLG:0,17][SIZ:F,3][DLY:5]   Today's lesson ends here.[N][PAU:B4][CLR]   Traffic accidents have been[N]   on the increase recently.[N][PAU:F0][CLR]    Everyone, be careful of[N]   cars when returning home.[N][PAU:68][CLD]`
