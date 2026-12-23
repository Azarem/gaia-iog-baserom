; ==============================================================================
; MenuText - blanks in the menu and status text
; ==============================================================================
; What it does: Uses the plain space in the menu strings where the ROM has the
;   solid blank character (█), and the other way round in the button legend box.
;   Will's name in the status text also loses its trailing space.
; Vanilla behavior: The strings differ from the ones here only in those blanks.
; Hooks (overrides): 173 places, as label#offset/length (hex) or label! for a whole string.
; Left out: labels that another patch here replaces whole, which wins:
;   system_strings.consolestring_01DD47 (SethsJewelItem.patch.asm)
;   system_strings.consolestring_01E06B (SethsJewelItem.patch.asm)
;   system_strings.consolestring_01E8E9 (OptionsMenu.patch.asm)
;   system_strings.consolestring_01E962 (RelicMenu.patch.asm)
;   system_strings.consolestring_01E9B7 (RelicMenu.patch.asm)
; ==============================================================================

---------------------------------------------

system_strings.consolestring_01DB40! |Red Jewel |
system_strings.consolestring_01DB51! |Incan[N] [LU:C]A|
system_strings.consolestring_01DB5C! |Incan[N] [LU:C]B |
system_strings.consolestring_01DB68! |Incan [N] Melody |
system_strings.consolestring_01DB78! |Herb    |
system_strings.consolestring_01DB81! |Blue Block|
system_strings.consolestring_01DB8C! |Wind [N] Melody |
system_strings.consolestring_01DB9B! |Lola's [N] Melody |
system_strings.consolestring_01DBAC! |Meat |
system_strings.consolestring_01DBB2! |Mine Key A|
system_strings.consolestring_01DBBD! |Mine Key B|
system_strings.consolestring_01DBC8! |Memory [N] Melody|
system_strings.consolestring_01DBD8! |Crystal [N] Ball|
system_strings.consolestring_01DBE7! |Elevator [N] Key  |
system_strings.consolestring_01DBF8! |Palace [N] Key|
system_strings.consolestring_01DC05! |Purify [N] Stone|
system_strings.consolestring_01DC14! |[LU:C]of[N] Hope |
system_strings.consolestring_01DC20! |Rama [N] Statue|
system_strings.consolestring_01DC2E! |Magic [N] Dust|
system_strings.consolestring_01DC3B! |Blue [N] Journal|
system_strings.consolestring_01DC4A! |Lance's [N]  Letter|
system_strings.consolestring_01DC5C! |Necklace [N] Stones|
system_strings.consolestring_01DC73! |Teapot  |
system_strings.consolestring_01DC7C! |Mushroom [N] Drop|
system_strings.consolestring_01DC8C! |Bag of [N] Gold|
system_strings.consolestring_01DC9A! |Black [N] Glasses  |
system_strings.consolestring_01DCAC! |Gorgon [N] Flower |
system_strings.consolestring_01DCFF! |Aura  |
system_strings.consolestring_01DD06! |Lola's [N] Letter |
system_strings.consolestring_01DD17! |Father's [N] Journal |
system_strings.consolestring_01DD2B! |Crystal [N] Ring|
system_strings.consolestring_01DD3A! |Red [N] Apple |
system_strings.consolestring_01DD50! |        |
system_strings.consolestring_01DD59! |        |
system_strings.consolestring_01DD62! |        |
system_strings.consolestring_01DD6B! |        |
system_strings.consolestring_01DD74! |        |
system_strings.consolestring_01DD7D! |        |
system_strings.consolestring_01DD86! |        |
system_strings.consolestring_01DD8F! |        |
system_strings.consolestring_01DD98! |        |
system_strings.consolestring_01DDA1! |        |
system_strings.consolestring_01DDAA! |        |
system_strings.consolestring_01DDB3! |        |
system_strings.consolestring_01DDBC! |        |
system_strings.consolestring_01DDC5! |        |
system_strings.consolestring_01DDCE! |Mystic [LU:C]|
system_strings.consolestring_01DDD8! |Mystic [LU:C]|
system_strings.consolestring_01DDE2! |Mystic [LU:C]|
system_strings.consolestring_01DDEC! |Mystic [LU:C]|
system_strings.consolestring_01DDF6! |Mystic [LU:C]|
system_strings.consolestring_01DE00! |Mystic [LU:C]|
system_strings.consolestring_01DE0A! |Mystic [LU:C]|
system_strings.consolestring_01DE14! |Mystic [LU:C]|
system_strings.consolestring_01DE9F! |Red Jewel |
system_strings.consolestring_01DEC5! |Herb    |
system_strings.consolestring_01DECE! |Blue Block|
system_strings.consolestring_01DED9! |Wind Melody |
system_strings.consolestring_01DEE6! |Lola's Melody |
system_strings.consolestring_01DEF5! |Meat |
system_strings.consolestring_01DEFB! |Mine Key A|
system_strings.consolestring_01DF06! |Mine Key B|
system_strings.consolestring_01DF11! |Memory Melody|
system_strings.consolestring_01DF1F! |Crystal Ball|
system_strings.consolestring_01DF2C! |Elevator Key  |
system_strings.consolestring_01DF3B! |Palace Key|
system_strings.consolestring_01DF46! |Purify Stone|
system_strings.consolestring_01DF53! |[LU:C]of Hope|
system_strings.consolestring_01DF5D! |Rama Statue|
system_strings.consolestring_01DF69! |Magic Dust|
system_strings.consolestring_01DF74! |Blue Journal|
system_strings.consolestring_01DF81! |Lance's letter  |
system_strings.consolestring_01DF92! |Necklace Stones|
system_strings.consolestring_01DFA7! |Teapot  |
system_strings.consolestring_01DFB0! |Mushroom Drop|
system_strings.consolestring_01DFBE! |Bag of Gold|
system_strings.consolestring_01DFCA! |Black Glasses  |
system_strings.consolestring_01DFDA! |Gorgon Flower |
system_strings.consolestring_01E02B! |Aura  |
system_strings.consolestring_01E032! |Lola's Letter |
system_strings.consolestring_01E041! |Father's Journal |
system_strings.consolestring_01E053! |Crystal Ring|
system_strings.consolestring_01E060! |Red Apple |
system_strings.consolestring_01E074! |        |
system_strings.consolestring_01E07D! |        |
system_strings.consolestring_01E086! |        |
system_strings.consolestring_01E08F! |        |
system_strings.consolestring_01E098! |        |
system_strings.consolestring_01E0A1! |        |
system_strings.consolestring_01E0AA! |        |
system_strings.consolestring_01E0B3! |        |
system_strings.consolestring_01E0BC! |        |
system_strings.consolestring_01E0C5! |        |
system_strings.consolestring_01E0CE! |        |
system_strings.consolestring_01E0D7! |        |
system_strings.consolestring_01E0E0! |        |
system_strings.consolestring_01E0E9! |        |
system_strings.consolestring_01E18C! |[DBL]Trade for goods[DBL]in town.|
system_strings.consolestring_01E1A6! |[DBL]Edward Castle[DBL][LU:6]Key.|
system_strings.consolestring_01E1BC! |[DBL][LU:C]shaped[DBL]like a spirit.|
system_strings.consolestring_01E1D5! |[DBL][LU:C]shaped[DBL]like a spirit.|
system_strings.consolestring_01E1EE! |[DBL]Told by father[DBL]to go to Incas[DBL]with melody.|
system_strings.consolestring_01E227! |[DBL]Diamond-shaped [DBL]block.|
system_strings.consolestring_01E23F! |[DBL]Melody played by [DBL]Incan Wind.|
system_strings.consolestring_01E25E! |[DBL]Melody learned[DBL][LU:E]Lola.|
system_strings.consolestring_01E276! |[DBL]Large Roast [DBL][LU:E]Edward [DBL]Castle.|
system_strings.consolestring_01E296! |[DBL]Key found[DBL]in morgue.|
system_strings.consolestring_01E2AC! |[DBL]Key obtained [DBL][LU:E]Laborer [DBL]in [LU:1]Mine.|
system_strings.consolestring_01E2D1! |[DBL]Memory Melody[DBL][LU:E]Laborer.[DBL][LU:9]Memory.|
system_strings.consolestring_01E2F5! |[DBL]Fits into[DBL]Crystal Tile.|
system_strings.consolestring_01E30E! |[DBL][LU:1]Mine[DBL]Elevator Key.|
system_strings.consolestring_01E324! |[DBL]Key to[DBL]Mu tunnel.|
system_strings.consolestring_01E337! |[DBL]Purifies fountain[DBL]in palace.|
system_strings.consolestring_01E355! |[DBL][LU:C]containing[DBL]hopes of[DBL]Mu people.|
system_strings.consolestring_01E377! |[DBL][LU:C]which[DBL]breaks the seal[DBL]of Rama.|
system_strings.consolestring_01E399! |[DBL]Magic powder.[DBL]Releases person[DBL][LU:E]painting.|
system_strings.consolestring_01E3C4! |[DBL]Journal found[DBL]by fireplace.|
system_strings.consolestring_01E3E1! |[DBL]Letter [LU:E][DBL]Lance.|
system_strings.consolestring_01E3F3! |[DBL]Necklace Lance[DBL]made for Lilly.|
system_strings.consolestring_01E413! |[DBL]Will given to[DBL]Russian Glass[DBL]Opponent.|
system_strings.consolestring_01E43A! |[DBL]Jar filled[DBL]with tears.|
system_strings.consolestring_01E452! |[DBL]Grows plants[DBL][LU:E]ends of[DBL]stalks.|
system_strings.consolestring_01E472! |[DBL]Prize from[DBL]Russian Glass.|
system_strings.consolestring_01E48D! |[DBL]Black glasses.[DBL]Protects from[DBL]bright light.|
system_strings.consolestring_01E4B9! |[DBL][LU:9]things[DBL]turned to stone.|
system_strings.consolestring_01E54C! |[DBL][LU:2]Knight[DBL]Shadow's Body[DBL]turns to water.|
system_strings.consolestring_01E574! |[DBL]Letter from[DBL]Lola and Bill.|
system_strings.consolestring_01E590! |[DBL]Will's father's[DBL]journal. Info on [DBL]Pyramid.|
system_strings.consolestring_01E5BC! |[DBL]Ring hidden[DBL]in Flute.|
system_strings.consolestring_01E5D3! |[DBL]Apple from[DBL]Euro Market.|
system_strings.consolestring_01E614! |Spin Dash|
system_strings.consolestring_01E627! |Aura Barrier|
system_strings.consolestring_01E675! |[LU:8][N] Dash |
system_strings.consolestring_01E67F! |[LU:8][N] Slider|
system_strings.consolestring_01E68A! |Spin [N] Dash|
system_strings.consolestring_01E697! |[LU:2][N] Friar|
system_strings.consolestring_01E6A1! |Aura [N] Barrier|
system_strings.consolestring_01E6B0! |Earth-[N] quaker|
system_strings.consolestring_01E6F6! |[DBL]Smash enemies[DBL]Destroy obstacles.|
system_strings.consolestring_01E718! |[DBL]Use Slide Attack[DBL]For small spaces.|
system_strings.consolestring_01E73C! |[DBL]Spinning attack.[DBL]Climb hills.|
system_strings.consolestring_01E75C! |[DBL]Attack shoots[DBL]out of sword.|
system_strings.consolestring_01E779! |[DBL]Wraps Barrier[DBL]around body.|
system_strings.consolestring_01E795! |[DBL]Causes Earthquake[DBL]Paralyzes Enemy.|
system_strings.consolestring_01E7B9! |[LU:2]1 |
system_strings.consolestring_01E7BE! |[LU:2]1 |
system_strings.consolestring_01E7C3! |[LU:2]1 |
system_strings.consolestring_01E7C8! |[LU:2]1 |
system_strings.consolestring_01E7D6! | Will|
system_strings.consolestring_01E7DD! | Freedan|
system_strings.consolestring_01E7E6! | Shadow|
system_strings.consolestring_01E7EE! | Shadow|
system_strings.consolestring_01E919! |[PAL:0][POS:96,5]Equipped.[DBL]Equipment[DBL][PAL:14][TBL:@misc_ui_strings,B26][PAL:0] button to use.|
system_strings.consolestring_01E975! |[PAL:0][POS:96,5][LU:B]item[DBL]and enter.|
system_strings.consolestring_01E98C! |[PAL:0][POS:96,5][LU:A]items?[DBL][LU:B]1st item.|
system_strings.consolestring_01E9A6! |[PAL:0][POS:96,5][LU:B]2nd item.|
system_strings.consolestring_01E9E2! |[PAL:0][POS:96,5][TBL:@item_name_line_table,AE8][DBL]Discard?[DBL]  No[DBL]  Yes|
system_strings.consolestring_01EA70! |[PAL:0][POS:96,5][TBL:@character_name_table,AD4]'s cond. [DBL]Use Attack Button [DBL]for explanation of[DBL][LU:2]Power.|

shared_word_table.shared_word_crystal! |Crystal |
shared_word_table.shared_word_diamond! |Diamond |
shared_word_table.shared_word_dark! |Dark |
shared_word_table.shared_word_hieroglyph! |Hieroglyph |
shared_word_table.shared_word_inca! |Inca |
shared_word_table.shared_word_mystery! |Mystery |
shared_word_table.shared_word_prison! |Prison |
shared_word_table.shared_word_plate! |Plate |
shared_word_table.shared_word_psycho! |Psycho |
shared_word_table.shared_word_restores! |Restores |
shared_word_table.shared_word_rearrange! |Rearrange |
shared_word_table.shared_word_select! |Select |
shared_word_table.shared_word_statue! |Statue |
shared_word_table.shared_word_uses! |Uses |
shared_word_table.shared_word_from! |from |
