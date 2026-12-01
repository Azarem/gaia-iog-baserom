; GaiaLabs Retranslation, chapter 16. Dialogue and Neil's glasses gift.

?INCLUDE 'na49_neil'
na49_neil.dialogstring_05D984! `[PAU:1E][CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: It's open, come in.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@CastleV051Will]Will: Neil. It's Will,[N]from South Cape.[END]`
na49_neil.dialogstring_05D9C1! `[CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: Will! Wow![WAI][N]You've really grown since[N]I last saw you.[WAI][N]That longer hair really[N]suits you, too.[END]`

?INCLUDE 'na49_lily'
na49_lily.dialogstring_05DDC0! `[CLD][BOR:7][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme1]Kara: Hello. We're Will's[N]friends. My name[AD][WAI][N]What's that horrible[N]smell?[END]`
na49_lily.dialogstring_05DDDF! `[CLD][BOR:6][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme2]Lilly: Kara! You can't[N]just say that![WAI][N]Try something nicer,[N]like...[WAI][N]"The room has a very[N]powerful smell."[END]`

?INCLUDE 'na49_neil'
na49_neil.dialogstring_05DA04! `[CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: That's hardly[N]better! You two are[N]brutally honest.[WAI][N]When I'm absorbed in an[N]invention, I stop noticing[N]little things like clothes[N]and bathing.[WAI][N]Still, I didn't think I[N]smelled that bad.[WAI][N]These socks haven't even[N]been on for a full month![END]`

?INCLUDE 'na49_lance'
na49_lance.dialogstring_05E1EE! `[CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme4]Lance: I've only had[N]mine on for three weeks.[N]Guess I lose![WAI][N]Of course... I did forget[N]a lot during that time.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme4]Lance: Wait a minute...[N]When I came to, I was in[N]fresh clothes.[N]Who changed me?![END]`

na49_lance.code_05E1E9! {
    COP [PrintDialogString] ( &NeilCottageLanceMessReply )
    RTL
}
NeilCottageLanceMessReply `[CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme4]Lance: It's a new thing,[N]not being the messiest[N]person[AD][PAU:18] It actually makes[N]me want to be cleaner.[END]`

?INCLUDE 'na49_kara'
; During the introduction, Will brings up the raft. Kara has a separate reply when spoken to.
na49_kara.dialogstring_05E086! `[CLD][BOR:7][DLG:3,4][SIZ:D,2][PRT:@RetranslationTheme1]Kara: This can't just[N]be normal for you boys![WAI][N]Will, please tell me[N]you're not like this![FIN][CLD][BOR:3][DLG:3,4][SIZ:D,3][PRT:@CastleV051Will]Will: I seem to[N]remember on the raft,[N]that[AD][FIN][CLD][BOR:2][DLG:3,6][SIZ:A,2][PRT:@RetranslationTheme1]Kara: THAT DOESN'T[N]COUNT![END]`

na49_kara.code_05E081! {
    COP [PrintDialogString] ( &NeilCottageKaraMuskReply )
    RTL
}
NeilCottageKaraMuskReply `[CLD][BOR:7][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme1]Kara: Anything I said[N]about enjoying your musk[N]was just sun poisoning[N]and heat stroke![END]`

?INCLUDE 'na49_neil'
na49_neil.dialogstring_05DAC7! `[CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: Alright, enough[N]about socks. Welcome. Make[N]yourselves at home.[WAI][N]I have leftovers that are[N]only a few days old...[WAI][N]I [SFX:A]think.[END]`
na49_neil.dialogstring_05DB1C! `[CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: It's been a while,[N]hasn't it?[WAI][N]I've built all sorts of[N]things since then.[WAI][N]There are four inventions[N]in this room I'm rather[N]proud of.[WAI][N]Go ahead and look around.[END]`

?INCLUDE 'na49_erik'
na49_erik.dialogstring_05E2CE! `[CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme3]Erik: I bet Seth would've[N]loved seeing all these[N]inventions[AD][END]`

?INCLUDE 'na49_tank'
na49_tank.dialogstring_05E327! `[CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: That's an oxygen[N]tank. It stores air.[WAI][N]Wear it and you can[N]breathe underwater.[WAI][N]Right now it only holds[N]about a minute's worth.[WAI][N]If I find a way to[N]compress the air, it could[N]last much longer.[END]`

?INCLUDE 'na49_wings'
na49_wings.dialogstring_05E419! `[CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: Those are aeroplane[N]wings.[WAI][N]They're part of a[N]machine made to fulfill[N]humanity's dream of[N]flying like birds.[WAI][N]The rest of the body is[N]much larger, and it needs[N]a long runway to take off.[WAI][N]That's why I keep it out[N]in the desert.[END]`

?INCLUDE 'na49_telescope'
na49_telescope.dialogstring_05E4F9! `[CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: That's the[N]telescope.[WAI][N]With it, you can see the[N]stars as if you could hold[N]them in your hand.[END]`

?INCLUDE 'na49_camera'
na49_camera.dialogstring_05E55C! `[CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: That's a camera.[WAI][N]It fixes an image of the[N]world onto photographic[N]paper.[WAI][N]The trouble is that an[N]exposure takes nearly 30[N]minutes.[WAI][N]Landscapes don't mind, but[N]people have to sit still[N]without blinking.[WAI][N]Their eyes often come[N]out bright red like a[N]rabbit's.[END]`

?INCLUDE 'na49_neil'
na49_neil.dialogstring_05DD04! `[BOR:D][DLG:3,4][SIZ:D,2][PRT:@RetranslationTheme6]Neil: Will, where are you[N]going?[FIN][CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]You took the trouble of[N]coming here, so relax a[N]while longer before you[N]go.[END]`
?INCLUDE 'f_inventory_full'

; The expedition conversation starts after Will owns the glasses.
na49_neil.loc_05D97C! {
    COP [BranchIfHasItem] ( #1C, &neil_expedition_conversation )
    COP [PrintDialogString] ( &NeilCottageGlassesOffer )
    COP [GiveItem] ( #1C, &neil_cottage_glasses_inventory_full )
    COP [PrintDialogString] ( &NeilCottageGlassesReceived )
  neil_expedition_conversation:
    COP [PrintDialogString] ( &dialogstring_05DB9C )
    COP [SetFlagByte] ( #06 )
    RTL
  neil_cottage_glasses_inventory_full:
    JML $@f_inventory_full.InventoryFullMessage
}

NeilCottageGlassesOffer `[CLD][BOR:D][DLG:3,4][SIZ:D,3][PRT:@RetranslationTheme6]Neil: Oh, and check out[N]these polarized lenses[N]I made![END]`
NeilCottageGlassesReceived `[CLD][DEF]Will receives the Black[N]Crystal Glasses![END]`

na49_neil.dialogstring_05DB9C! `[CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: You're a long way[N]from South Cape. What[N]brings you out here?[FIN][CLD][DEF]Will tells Neil about his[N]father's voice, the ruins,[N]and the scattered Mystic[N]Statues.[FIN][CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: Hm. Now that's[N]interesting. I've studied[N]ancient ruins a little[N]myself.[WAI][N]These ruins belong to[N]different peoples and[N]different ages.[WAI][N]Yet their legends keep[N]circling the same stars.[WAI][N]There's a theory that if[N]you draw lines between[N]the ruins on a map, they[N]form Cygnus, the swan.[END]`

?INCLUDE 'na49_kara'
na49_kara.dialogstring_05E0C1! `[CLD][BOR:7][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme1]Kara: Cygnus?![FIN][CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: Exactly. And the[N]Tower of Babel, where[N]Will's father vanished,[WAI][N]lies almost perfectly in[N]the center of that giant[N]swan.[END]`

?INCLUDE 'na49_lily'
na49_lily.dialogstring_05DE46! `[CLD][BOR:6][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme2]Lilly: There's also that[N]new red star beneath[N]Cygnus lately…[FIN][CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: Exactly! Good eye.[WAI][N]I believe it may be the[N]comet described in those[N]legends.[WAI][N]I was already planning an[N]expedition to the Nazca[N]lines to investigate the[N]theory.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme3]Erik: What are the[N]Nazca lines?[FIN][CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: They're enormous[N]ancient markings in the[N]ground.[WAI][N]One of the best known is a[N]giant bird.[WAI][N]A new star. Ancient ruins.[N]Legends from cultures[N]that never should have[N]known one another.[WAI][N]Those pieces fit together[N]far too neatly to be mere[N]coincidence.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@CastleV051Will]Will: I need to go with[N]you. My father said he[N]needed my help.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme4]Lance: We're goin'[N]with ya.[WAI][N]We're in this together,[N]Will.[WAI][N]And if your dad's still[N]alive... maybe mine is[N]too.[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme1]Kara: I had one of[N]those dreams recently...[WAI][N]There was a giant bird,[N]and a place where the[N]ground seemed to face up[N]toward the sky.[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme4]Lance: Wait... Will isn't[N]the only one havin'[N]premonitions?[FIN][CLD][BOR:3][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme3]Erik: What's a...[N]premo-nition?[FIN][CLD][BOR:7][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme1]Kara: I don't know[N]what it meant...[WAI][N]But maybe it's connected.[FIN][CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Neil: Then we have even[N]more reason to go.[WAI][N]Nazca is about a week's[N]walk east.[FIN][::][CLD][BOR:D][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme6]Ready to leave?[N][PAL:0] Yes[N] No[PAL:4]`
na49_lily.dialogstring_05DF9F! `[CLR]Neil: Hey, don't say that.[N]You know, to tell you the[N]truth, I want to go[N]myself.[FIN][JMP:&dialogstring_05DE46+M]`
na49_lily.dialogstring_05DFC3! `[CLR]Neil: Alright…! I guess[N]it's settled then.[END]`

?INCLUDE 'na49_lance'
na49_lance.dialogstring_05E227! `[CLD][DEF]The party heads for the[N]Nazca desert.[END]`

?INCLUDE 'na49_lily'
na49_lily.dialogstring_05DFDC! `[CLD][BOR:6][DLG:3,4][SIZ:D,4][PRT:@RetranslationTheme2]Lilly: He's Will's cousin,[N]so I'll be polite[AD][WAI][N]But are inventors always[N]like this?[END]`
