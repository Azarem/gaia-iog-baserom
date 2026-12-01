; GaiaLabs Retranslation, chapter 26. Dialogue only.

?INCLUDE 'wa79_kara'
wa79_kara.dialogstring_07A811! `[BOR:7][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme1]Kara: That thing that[N]they call a Kruk is a[N]weird animal, isn't it…?[END]`

?INCLUDE 'wa79_erik'
wa79_erik.dialogstring_07A4C8! `[CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme3]Erik: There's a full moon[N]tonight.[WAI][N]Somehow, towns always feel[N]a little different under[N]a full moon.[END]`

?INCLUDE 'wa79_neil'
; Neil's festival-night entry runs after the Great Wall reunion and before Russian Glass.
; Saved flag $01F9 records the group discussion once per playthrough.
wa79_neil.code_07A1BA! {
    COP [BranchOnFlagWord] ( #$01F9, #01, &WatermiaReunionReady )
    LDA #$CFFC
    TSB $joypadMaskStd
    COP [WaitByte] ( #1D )
    COP [PrintDialogString] ( &WatermiaReunionDialogue )
    COP [SetFlagWord] ( #$01F9 )
    LDA #$CFFC
    TRB $joypadMaskStd

  WatermiaReunionReady:
    COP [SetInteractHandler] ( &code_07A1CF )
    COP [SetEntryHere]
    RTL
}
WatermiaReunionDialogue `[CLD][DEF]Will, Lance, and Lilly[N]return to Luke's house.[WAI][N]Once everyone is together,[N]they talk about where to[N]go next.[FIN][CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: There are more[N]ancient ruins to the west.[WAI][N]To get there, we'll need[N]Kruks or some other way[N]across the desert.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme3]Erik: Where are we[N]supposed to find enough[N]Kruks for everybody?[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme4]Lance: Before ya start[N]countin'[AD] I'm stayin'[N]here.[WAI][N]I think my dad might get[N]better if someone looks[N]after him.[WAI][N]I'm not leavin' him again.[FIN][CLD][BOR:6][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme2]Lilly: I'm staying, too.[N]I'll miss you all, but[N]I want to be here with[N]Lance.[WAI][N]I hope you understand.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme1]Kara: Of course we do.[N]We're happy for you both.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme4]Lance: You all had better[N]come back and visit![END]`

wa79_neil.dialogstring_07A255! `[CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: There's a vast[N]desert west of here.[WAI][N]We can't cross it on foot.[N]We'll need Kruks.[WAI][N]The question is where to[N]find some[AD][END]`

?INCLUDE 'wa79_lily'
wa79_lily.dialogstring_07AA34! `[CLD][BOR:6][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme2]Lilly: I hope Lance gets[N]to spend more time with[N]his father.[END]`

?INCLUDE 'wa79_lance'
wa79_lance.dialogstring_07ADA9! `[CLD][BOR:3][DLG:3,4][SIZ:D,2][PRT:@RetranslationTheme4]Lance: It may take time,[N]but my dad's still there.[END]`

?INCLUDE 'wa78_moving_woman'
wa78_moving_woman.dialogstring_07846A! `[CLD][BOR:9][DLG:3,11][SIZ:D,4][PRT:@RetranslationTheme1C]Woman: A girl in pink was[N]making a wish on that[N]lotus leaf a moment ago.[END]`

?INCLUDE 'wa78_glass_game'
wa78_glass_game.dialogstring_0796A9! `[BOR:9][DLG:3,11][SIZ:D,4][PRT:@RetranslationTheme1C]This is where we meet for[N]Russian Glass.[N]Are you participating?[WAI][N][PAL:0] Yes[N] No[PAL:4]`
wa78_glass_game.dialogstring_0796DE! `[CLR]Alright, in that case, go[N]home. Then forget[N]everything you saw here.[END]`
wa78_glass_game.dialogstring_079704! `[CLR]You're really wagering[N]your life on Russian[N]Glass?![FIN]This is not a harmless[N]game.[FIN]I'll ask once more.[N]Do you truly accept the[N]risk?[WAI][N][PAL:0] Yes[N] No[PAL:4]`
wa78_glass_game.dialogstring_07977A! `[CLR]Very well. The one[N]standing there is the[N]opponent you're competing[N]against.[FIN]He's a veteran of this[N]game. I've never seen a[N]human being with luck[N]like his.[FIN]Alright. You may ask him[N]about the rules.[END]`
wa78_glass_game.dialogstring_0797E6! `[BOR:9][DLG:3,15][SIZ:D,2][PRT:@RetranslationTheme1C]Another young life will be[N]reduced to ashes tonight…[END]`
wa78_glass_game.dialogstring_079610! `[BOR:9][DLG:3,13][SIZ:D,3][PRT:@RetranslationTheme1C]There is no other game as[N]exciting as this. I'm[N]shaking.[END]`
wa78_glass_game.dialogstring_0795B9! `[BOR:9][DLG:3,13][SIZ:D,3][PRT:@RetranslationTheme1C]How can you bet your life[N]like this? You're still[N]young.[END]`
wa78_glass_game.dialogstring_079835! `[BOR:9][DLG:3,15][SIZ:D,2][PRT:@RetranslationTheme1C]You have courage, don't[N]you?[END]`
wa78_glass_game.dialogstring_07986C! `[BOR:9][DLG:3,11][SIZ:D,4][PRT:@RetranslationTheme1C]It seems that your[N]opponent has earned a lot[N]of money through this[N]game.[WAI][N]I wonder what in the[N]world he's using it for…[END]`
wa78_glass_game.dialogstring_0792F7! `[CLD][BOR:9][DLG:3,11][SIZ:D,4][PRT:@RetranslationTheme24]Competitor: Hmph. You're[N]barely old enough to know[N]what a life is worth.[WAI][N]The rules are simple.[N]One of five glasses holds[N]poison.[WAI][N]We take turns drinking.[WAI][N]If you pick the poisoned[N]glass, you lose.[WAI][N]If there's only one left,[N]you've already lost.[WAI][N]I'll go first.[END]`
wa78_glass_game.dialogstring_0793B6! `[CLD][BOR:9][DLG:3,15][SIZ:D,2][PRT:@RetranslationTheme24]Competitor:[N]Raaaaaaaaagh[AD]!![FIN][CLD][DEF][SFX:0]The competitor drains the[N]contents of the glass in[N]one gulp[AD][END]`
wa78_glass_game.dialogstring_079922! `[CLD][BOR:3][DLG:3,11][SIZ:D,4][PRT:@CastleV051Thought](This glass looks dark[N]red, almost like blood.)[WAI][N](Is this strange power[N]in my body warning me[AD]?)[FIN](Should I drink it?)[N][PAL:0] Yes[N] No[PAL:4]`
wa78_glass_game.dialogstring_079992! `[CLR]Will: I'll skip this[N]glass…[END]`
wa78_glass_game.dialogstring_0799AF! `[CLR]Will: My body[N]is getting numb…[END]`
wa78_glass_game.dialogstring_0798E8! `[DEF]Will closes his eyes and[N]drinks the glass in one[N]swallow.[END]`
wa78_glass_game.dialogstring_079401! `[BOR:9][DLG:3,13][SIZ:D,3][PRT:@RetranslationTheme24]Competitor: Humph…! You're[N]damn lucky… I guess it's[N]my turn next.[END]`
wa78_glass_game.dialogstring_079422! `[BOR:9][DLG:3,13][SIZ:D,3][PRT:@RetranslationTheme24]Competitor: Hey, it's[N]your turn! Don't lose your[N]nerve and run away![END]`
wa78_glass_game.dialogstring_07944D! `[BOR:9][DLG:3,15][SIZ:D,2][PRT:@RetranslationTheme24]Competitor: One glass[N]left[AD][WAI][CLD][PAU:3C][BOR:9][DLG:3,15][SIZ:D,2][PRT:@RetranslationTheme1C][DLY:2]Spectator: It's over![N]The boy won![FIN][DLY:0]Spectator: Stop! You[N]don't have to drink it![FIN][CLD][BOR:9][DLG:3,11][SIZ:D,4][PRT:@RetranslationTheme24][DLY:3]Competitor: No.[PAU:1E] I won't[N]crawl away in shame.[FIN][CLD][DLG:3,15][SIZ:D,2][SFX:0][DLY:2]The man lifts the final[N]glass.[END]`
wa78_glass_game.dialogstring_079520! `[CLD][BOR:9][DLG:3,13][SIZ:D,3][PRT:@RetranslationTheme1C]Spectator: Put it down![N]You've already lost![FIN][CLD][BOR:9][DLG:3,13][SIZ:D,3][PRT:@RetranslationTheme1C]There's no need to hurry[N]toward death![FIN][CLD][DEF][SFX:0]Ignoring the crowd, the[N]man drains the glass.[END]`

?INCLUDE 'wa7D_glass_opponent'
wa7D_glass_opponent.dialogstring_078E2D! `[CLD][BOR:9][DLG:3,11][SIZ:D,4][PRT:@RetranslationTheme1C]Woman: You were my[N]husband's opponent in[N]Russian Glass, weren't[N]you?[WAI][N]He told me he'd found good[N]work and that I shouldn't[N]worry.[WAI][N]I never imagined this was[N]what he meant.[WAI][N]He left this letter marked[N]"To My Opponent."[N]Please read it.[WAI][N]There are four Kruks[N]outside. He wanted you to[N]have them.[END]`

?INCLUDE 'wa78_women'
wa78_women.dialogstring_078B3B! `[CLD][BOR:9][DLG:3,11][SIZ:D,4][PRT:@RetranslationTheme1C]Woman: We never needed[N]money that badly.[WAI][N]Being beside someone you[N]love is its own kind of[N]good fortune.[END]`

?INCLUDE 'item_use_system'
item_use_system.dialogstring_039696! `[DLG:3,15][SIZ:D,2]Will gently opens and[N]reads the will.[FIN][CLD][BOR:1][DLG:3,13][SIZ:D,3][PRT:@RetranslationTheme24] [N]      To My Opponent[N] [FIN][CLD][BOR:1][DLG:3,B][SIZ:D,7][PRT:@RetranslationTheme24]If I die, do not mourn me[N]or blame yourself.[N]Russian Glass did not put[N]me at death's door.[N]An incurable illness did[N]that half a year ago.[FIN]I became obsessed with[N]earning as much money as[N]I could before I died.[N]I wanted my wife and the[N]child I will never meet to[N]be safe after I was gone.[FIN]But much of the money I[N]earned came from work that[N]made other people suffer.[N]I told myself it was for[N]my family. That did not[N]make the harm disappear.[WAI][N]So I chose this final[N]wager. Foolish, perhaps,[N]but mine to choose.[WAI][N]If you defeat me, take my[N]four beloved Kruks. And[N]spend whatever life you[N]have better than I did.[FIN]P.S. Don't tell my wife[N]about the illness or my[N]regrets. It will be easier[N]for her to move on if part[N]of her resents me.[FIN]I want her to find[N]happiness again, and[N]regrets and my ghost would[N]only haunt her if she[N]knew.[END]`

?INCLUDE 'wa78_prize_kruk'
wa78_prize_kruk.dialogstring_079B30! `[CLD][BOR:3][DLG:3,11][SIZ:D,4][PRT:@CastleV051Thought](These must be the Kruks[N]the letter mentioned.)[WAI][N](I need to tell everyone[N]what happened.)[END]`

?INCLUDE 'wa79_kara'
wa79_kara.dialogstring_07A833! `[BOR:7][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme1]Kara: They say Neil[N]wasn't born in any old[N]house.[WAI][N]His family runs a trading[N]company from their mansion[N]in the town of Euro.[END]`

?INCLUDE 'wa79_erik'
wa79_erik.dialogstring_07A506! `[BOR:3][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme3]Erik: Why do we have to[N]part with Lance and Lilly[N]now…?[END]`

?INCLUDE 'wa79_lance'
; Play the farewell once per run; talking to Lance still cues Neil each visit.
wa79_lance.code_07AD07! {
    COP [BranchOnFlagByte] ( #A5, #01, &code_07AD15 )
    COP [BranchOnFlagWord] ( #$01FA, #01, &WatermiaFarewellRepeat )
    COP [PrintDialogString] ( &WatermiaFarewellDialogue )
    COP [SetFlagWord] ( #$01FA )
    BRA WatermiaFarewellReady

  WatermiaFarewellRepeat:
    COP [PrintDialogString] ( &dialogstring_07ADEA )

  WatermiaFarewellReady:
    COP [SetFlagByte] ( #01 )
    RTL
}

WatermiaFarewellDialogue `[CLD][DEF]Will approaches Lance.[N]Kara tries to wipe her[N]eyes before anyone[N]notices.[FIN][CLD][BOR:6][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme2]Lilly: You seemed so happy[N]for us the other day.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme1]Kara: I was. I am.[N]I just thought it would[N]take longer to find the[N]Kruks.[WAI][N]I thought we'd have more[N]time.[FIN][CLD][BOR:6][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme2]Lilly: I understand.[N]When I first met you,[N]I thought you were a[N]sheltered, spoiled brat-[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme1]Kara: I was![FIN][CLD][BOR:6][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme2]Lilly: But now you're the[N]one I'll miss most.[WAI][N]I never had a sister[N]growing up. I didn't[N]think I needed one, but[AD][WAI][N]I really should've said[N]all this in private,[N]shouldn't I?[FIN][CLD][DEF]Kara and Lilly are both[N]crying now. Across the[N]table, Erik gives up[N]pretending he isn't.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme4]Lance: Good thing these[N]houses float, or you might[N]flood the place.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme1]Kara: Oh, quiet, you![N]Lilly, we'll always be[N]sisters. And we'll come[N]back and visit![END]`

wa79_lance.dialogstring_07ADEA! `[CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme4]Lance: I'll look after[N]Dad. You all take care,[N]alright?[END]`

?INCLUDE 'wa79_lily'
wa79_lily.dialogstring_07AA5E! `[CLD][BOR:6][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme2]Lilly: Take care, Will.[N]I'll miss you all.[END]`

?INCLUDE 'wa79_neil'
wa79_neil.dialogstring_07A2BE! `[CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: Four Kruks?[N]Those are worth a fortune.[WAI][N][AD]You look like there's a[N]story behind them.[N]I won't pry.[WAI][N]We can head west to Euro.[N]Talk to Lance before we[N]leave.[END]`
wa79_neil.dialogstring_07A366! `[CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: The Kruks are ready.[N]We'll stop in Euro on our[N]way to the ruins.[WAI][N]My parents live there,[N]so we'll have a place to[N]rest and stock up.[WAI][PAU:1E][N]All right. Let's head for[N]Euro.[END]`
