; ==============================================================================
; InputMasks - button masks for the remappable controls
; ==============================================================================
; What it does: Rewrites every button mask in the vanilla code, so that the
;   buttons follow the remap table ($0DA6-$0DB4) and lockouts also cover it.
; Vanilla behavior: The old mask is given at the end of each line.
; Hooks (overrides): 462 single instructions, as label#offset. Each entry replaces
;   one instruction, or one table word, with one of the same size.
; Hazards: Offsets are hex, from the label, in the extracted code. An entry must
;   not name a label that another patch here replaces whole (label!): patches
;   apply in folder order, so the offset could land in the new code. These are
;   left out for that reason, and carry their own masks in the patch named:
;     player_character.AttackInit (MergeInputFlags.patch.asm)
;     dm40_trapped_slave.code_05D7CB (TrappedSlaveSparkle.patch.asm)
;     dm47_sam.loc_05D24B (APUWaitFixes.patch.asm)
;     sp5C_stone_coffin.code_0691BE (APUWaitFixes.patch.asm)
;     DialogStringRenderer.DialogCmd_WaitForButton (MergeInputFlags.patch.asm)
;     DialogStringRenderer.loc_03E6AA (MergeInputFlags.patch.asm)
;     DialogStringRenderer.DialogCmd_WaitForAnyInput (MergeInputFlags.patch.asm)
;     DialogStringRenderer.loc_03E6D8 (MergeInputFlags.patch.asm)
;     inventory_menu.UseItemRefreshCursor (EnhancedInvItemPicker.patch.asm)
;     inventory_menu.ArrangeTargetLoop (EnhancedInvItemPicker.patch.asm)
;     inventory_menu.DiscardGridLoop (RelicMenu.patch.asm)
;     sE6_gaia.GaiaSaveConfirm (Utils.patch.asm)
;     sE6_gaia.GaiaAuraGiftSequence (APUWaitFixes.patch.asm)
;     sE6_gaia.AbilityGrantSequence (APUWaitFixes.patch.asm)
;     sE6_gaia.AuraItemGrant (APUWaitFixes.patch.asm)
;     ir1D_wind_melody.code_09C58D (APUWaitFixes.patch.asm)
;     sc06_lola.code_049985 (APUWaitFixes.patch.asm)
; ==============================================================================

---------------------------------------------

sEA_solid_arm.code_08F70C#21 { LDA #$EFFC }                                              ;was #$EFF0
sEA_solid_arm.code_08F754#9 { LDA #$EFFC }                                               ;was #$EFF0
sEA_solid_arm.loc_08FA06#0 { LDA #$EFFC }                                                ;was #$EFF0

btE1_comet_soon.code_099641#0 { LDA #$FFFC }                                             ;was #$FFF0
btE1_comet_soon.code_099641#42 { LDA #$DFFC }                                            ;was #$DFF0
btE1_comet_soon.code_099641#75 { LDA #$EFFC }                                            ;was #$EFF0
btE1_comet_soon.loc_0996FA#3B { LDA #$CFFC }                                             ;was #$CFF0

sF7_credits.code_09D650#3E { LDA #$FFFC }                                                ;was #$FFF0

pyDD_teleporter.code_0BAE18#5 { LDA #$CFFC }                                             ;was #$CFF0
pyDD_teleporter.loc_0BAE99#1C { LDA #$CFFC }                                             ;was #$CFF0

player_character.loc_02C405#17 { BIT #$0080 }                                            ;was #$8000
player_character.loc_02C4BD#13 { COP [BranchIfPressed] ( #$0FB0, &IdleAnimReturn ) }     ;was #$8F30
player_character.CheckAttackWhileWalking#0 { COP [BranchIfPressed] ( #$0080, &WalkAbortToIdle ) } ;was #$8000
player_character.LedgeJumpEntry#A { LDA #$0008 }                                         ;was #$4000
player_character.LedgeJumpLand#13 { LDA #$0008 }                                         ;was #$4000
player_character.loc_02C6CE#0 { COP [BranchIfPressed] ( #$0080, &LedgeJumpDropAttack ) } ;was #$8000
player_character.loc_02C714#22 { LDA #$0008 }                                            ;was #$4000
player_character.LadderClimbSouth#10 { LDA #$CFFC }                                      ;was #$CFF0
player_character.LadderClimbNorth#10 { LDA #$CFFC }                                      ;was #$CFF0
player_character.LadderLandBottom#6 { LDA #$CFFC }                                       ;was #$CFF0
player_character.LadderReachTop#6 { LDA #$CFFC }                                         ;was #$CFF0
player_character.loc_02CA9F#22 { COP [BranchIfPressed] ( #$0080, &AttackEast ) }         ;was #$8000
player_character.loc_02CAD7#22 { COP [BranchIfPressed] ( #$0080, &AttackWest ) }         ;was #$8000
player_character.loc_02CB27#22 { COP [BranchIfPressed] ( #$0080, &AttackNorth ) }        ;was #$8000
player_character.loc_02CB5F#22 { COP [BranchIfPressed] ( #$0080, &AttackSouth ) }        ;was #$8000
player_character.CheckRunAttack#1C { COP [BranchIfPressed] ( #$0080, &RunAttackSpeedCheck ) } ;was #$8000
player_character.RunAttackFlagSetup#5 { LDA #$0080 }                                     ;was #$8000
player_character.RunAttackCleanup#5 { LDA #$0080 }                                       ;was #$8000
player_character.loc_02CD52#0 { COP [BranchIfPressed] ( #$0080, &AttackSouth ) }         ;was #$8000
player_character.loc_02CDD3#0 { COP [BranchIfPressed] ( #$0080, &AttackNorth ) }         ;was #$8000
player_character.loc_02CE51#0 { COP [BranchIfPressed] ( #$0080, &AttackWest ) }          ;was #$8000
player_character.loc_02CECF#0 { COP [BranchIfPressed] ( #$0080, &AttackEast ) }          ;was #$8000
player_character.AttackRedirect#8 { LDA #$0080 }                                         ;was #$8000

dark_space.DarkSpaceMonitorStartWarp#0 { LDA #$CFFC }                                    ;was #$CFF0

av6A_erik.code_06C4D7#6 { LDA #$CFFC }                                                   ;was #$CFF0
av6A_erik.code_06C4D7#33 { LDA #$CFFC }                                                  ;was #$CFF0

av69_lance.code_06BA88#C { LDA #$CFFC }                                                  ;was #$CFF0
av69_lance.code_06BA88#5D { LDA #$CFFC }                                                 ;was #$CFF0

av74_kara.code_06D171#C { LDA #$FFFC }                                                   ;was #$FFF0

av75_voice_rooms.loc_06D8CA#2B { LDA #$CFFC }                                            ;was #$CFF0
av75_voice_rooms.loc_06D8CA#38 { LDA #$CFFC }                                            ;was #$CFF0
av75_voice_rooms.loc_06D90B#0 { LDA #$CFFC }                                             ;was #$CFF0
av75_voice_rooms.code_06DA0C#0 { LDA #$CFFC }                                            ;was #$CFF0

st68_lily.code_06B51F#4 { LDA #$CFFC }                                                   ;was #$CFF0

st68_neil.code_06AAEA#2 { LDA #$CFFC }                                                   ;was #$CFF0
st68_neil.code_06AAEA#12 { LDA #$CFFC }                                                  ;was #$CFF0
st68_neil.code_06AB1D#0 { LDA #$CFFC }                                                   ;was #$CFF0
st68_neil.code_06AB30#4 { LDA #$CFFC }                                                   ;was #$CFF0

awB0_intro.code_0897E3#F { LDA #$CFFC }                                                  ;was #$CFF0
awB0_intro.code_0897E3#1C { LDA #$CFFC }                                                 ;was #$CFF0

awB3_ledge_jump_trigger.code_0898EF#3 { LDA #$CFFC }                                     ;was #$CFF0

awBF_spirit_guide.code_089AD4#0 { LDA #$FFFC }                                           ;was #$FFF0
awBF_spirit_guide.code_089B1F#0 { LDA #$FFFC }                                           ;was #$FFF0
awBF_spirit_guide.code_089B31#0 { LDA #$FFFC }                                           ;was #$FFF0
awBF_spirit_guide.code_089B54#0 { LDA #$FFFC }                                           ;was #$FFF0

awBC_blinding_light.code_089A1F#9 { LDA #$CFFC }                                         ;was #$CFF0
awBC_blinding_light.code_089A1F#16 { LDA #$CFFC }                                        ;was #$CFF0

player_transition_handlers.PlayerFallFromHeight#0 { LDA #$CFFC }                         ;was #$CFF0
player_transition_handlers.PlayerFallFromHeight#4C { LDA #$CFFC }                        ;was #$CFF0

future_vision_cutscene.code_03A1FD#0 { LDA #$FFFC }                                      ;was #$FFF0

btDE_kara_missing.code_098623#22 { LDA #$CFFC }                                          ;was #$CFF0
btDE_kara_missing.code_098623#2F { LDA #$CFFC }                                          ;was #$CFF0

btDE_monologue.loc_0998C6#9 { LDA #$CFFC }                                               ;was #$CFF0
btDE_monologue.loc_0998C6#16 { LDA #$CFFC }                                              ;was #$CFF0
btDE_monologue.code_0998F5#0 { LDA #$CFFC }                                              ;was #$CFF0
btDE_monologue.code_0998F5#17 { LDA #$CFFC }                                             ;was #$CFF0

btDE_olman.code_09880B#1D { LDA #$EFFC }                                                 ;was #$EFF0
btDE_olman.code_098891#1B { LDA #$EFFC }                                                 ;was #$EFF0

btE2_brought_back.code_0997CF#17 { LDA #$CFFC }                                          ;was #$CFF0
btE2_brought_back.loc_099827#27 { LDA #$CFFC }                                           ;was #$CFF0

btDC_plane_jumping.code_098149#0 { LDA #$EFFC }                                          ;was #$EFF0

btE1_light_elevator.code_09959C#5 { LDA #$CFFC }                                         ;was #$CFF0
btE1_light_elevator.loc_0995E9#26 { LDA #$CFFC }                                         ;was #$CFF0

btDF_crystal_ring.code_0999CC#0 { LDA #$CFFC }                                           ;was #$CFF0
btDF_crystal_ring.loc_099A12#25 { LDA #$CFFC }                                           ;was #$CFF0

btDF_kara.code_099EA2#0 { LDA #$CFFC }                                                   ;was #$CFF0
btDF_kara.code_099EA2#4E { LDA #$CFFC }                                                  ;was #$CFF0

btE4_kara.loc_098DA2#7 { LDA #$CFFC }                                                    ;was #$CFF0

btE4_olman.code_098F95#F { LDA #$CFFC }                                                  ;was #$CFF0
btE4_olman.code_098F95#1C { LDA #$CFFC }                                                 ;was #$CFF0
btE4_olman.code_099050#C { LDA #$CFFC }                                                  ;was #$CFF0
btE4_olman.code_0992BA#22 { LDA #$CFFC }                                                 ;was #$CFF0

btE3_kara.code_098529#4 { LDA #$CFFC }                                                   ;was #$CFF0
btE3_kara.code_098529#19 { LDA #$CFFC }                                                  ;was #$CFF0

sE8_dark_gaia.code_0CF154#3 { LDA #$FFFC }                                               ;was #$FFF0

daC8_neil.code_08A5B1#15 { LDA #$CFFC }                                                  ;was #$CFF0
daC8_neil.code_08A5B1#33 { LDA #$CFFC }                                                  ;was #$CFF0

daC4_kara.code_08A4D6#3 { LDA #$CFFC }                                                   ;was #$CFF0
daC4_kara.code_08A4D6#10 { LDA #$CFFC }                                                  ;was #$CFF0

dm43_elevator.code_0AA5CE#0 { LDA #$CFFC }                                               ;was #$CFF0
dm43_elevator.loc_0AA5F5#0 { LDA #$CFFC }                                                ;was #$CFF0
dm43_elevator.code_0AA60D#0 { LDA #$CFFC }                                               ;was #$CFF0
dm43_elevator.loc_0AA634#0 { LDA #$CFFC }                                                ;was #$CFF0

dm3E_intro.code_05F99F#0 { LDA #$CFFC }                                                  ;was #$CFF0
dm3E_intro.code_05F9B2#0 { LDA #$CFFC }                                                  ;was #$CFF0

dm47_sam.loc_05D271#C { LDA #$FFFC }                                                     ;was #$FFF0
dm47_sam.code_05D286#A { LDA #$FFFC }                                                    ;was #$FFF0

ec11_countdown.code_09BDCB#0 { LDA #$CFFC }                                              ;was #$CFF0
ec11_countdown.code_09BDCB#13 { LDA #$CFFC }                                             ;was #$CFF0

ec0C_force_hint.loc_04DCA8#0 { LDA #$CFFC }                                              ;was #$CFF0
ec0C_force_hint.loc_04DCA8#D { LDA #$CFFC }                                              ;was #$CFF0

ec13_lily.code_09BF93#18 { LDA #$CFFC }                                                  ;was #$CFF0
ec13_lily.code_09BF93#25 { LDA #$CFFC }                                                  ;was #$CFF0
ec13_lily.code_09BFE1#3 { LDA #$CFFC }                                                   ;was #$CFF0
ec13_lily.code_09BFE1#4E { LDA #$CFFC }                                                  ;was #$CFF0
ec13_lily.code_09C037#5 { LDA #$CFFC }                                                   ;was #$CFF0
ec13_lily.code_09C037#12 { LDA #$CFFC }                                                  ;was #$CFF0

ec0B_cell.code_04D205#1C { LDA #$CFFC }                                                  ;was #$CFF0
ec0B_cell.code_04D205#29 { LDA #$CFFC }                                                  ;was #$CFF0
ec0B_cell.code_04D275#0 { LDA #$CFFC }                                                   ;was #$CFF0
ec0B_cell.code_04D275#21 { LDA #$CFFC }                                                  ;was #$CFF0

ec0A_edward.code_04C3CB#11 { LDA #$CFFC }                                                ;was #$CFF0

ec0A_kara_guard.code_04C94A#41 { LDA #$CFFC }                                            ;was #$CFF0
ec0A_kara_guard.code_04C9D7#7 { LDA #$CFFC }                                             ;was #$CFF0

ec0A_kara.code_04CBBD#0 { LDA #$CFFC }                                                   ;was #$CFF0
ec0A_kara.code_04CBBD#3B { LDA #$CFFC }                                                  ;was #$CFF0

ec0A_left_guard.code_04BFE7#10 { LDA #$CFFC }                                            ;was #$CFF0
ec0A_left_guard.code_04BFFD#20 { LDA #$CFFC }                                            ;was #$CFF0

ec0A_throne_guards.loc_04C744#19 { LDA #$CFFC }                                          ;was #$CFF0

s90_changed_world.code_0BDE43#0 { LDA #$FFFC }                                           ;was #$FFF0

sF0_class_dismissed.code_09DB6A#1D { LDA #$FFFC }                                        ;was #$FFF0

sE5_epilogue.code_0BD309#0 { LDA #$FFFC }                                                ;was #$FFF0

s89_new_babel.code_0BE02C#0 { LDA #$FFFC }                                               ;was #$FFF0

eu91_intro.code_07BE25#B { LDA #$CFFC }                                                  ;was #$CFF0
eu91_intro.code_07BE25#84 { LDA #$CFFC }                                                 ;was #$CFF0

eu97_clerk1.code_07CBA9#0 { LDA #$CFFC }                                                 ;was #$CFF0

eu97_clerk2.code_07CC3C#8 { LDA #$CFFC }                                                 ;was #$CFF0
eu97_clerk2.code_07CC3C#1D { LDA #$CFFC }                                                ;was #$CFF0

eu92_rofsky.code_07D5EA#9 { LDA #$CFFC }                                                 ;was #$CFF0
eu92_rofsky.code_07D5EA#16 { LDA #$CFFC }                                                ;was #$CFF0

eu96_neil.code_07DB28#1B { LDA #$CFFC }                                                  ;was #$CFF0
eu96_neil.code_07DB28#2F { LDA #$CFFC }                                                  ;was #$CFF0
eu96_neil.code_07DB5F#0 { LDA #$EFFC }                                                   ;was #$EFF0
eu96_neil.code_07DB5F#6A { LDA #$EFFC }                                                  ;was #$EFF0

eu95_neils_father.code_07E1BD#19 { LDA #$EFFC }                                          ;was #$EFF0
eu95_neils_father.code_07E1BD#57 { LDA #$EFFC }                                          ;was #$EFF0

fr33_erik.code_05CD77#12 { LDA #$CFFC }                                                  ;was #$CFF0
fr33_erik.code_05CD77#26 { LDA #$CFFC }                                                  ;was #$CFF0

fr32_locked_door.code_05CFDF#5 { LDA #$CFFC }                                            ;was #$CFF0
fr32_locked_door.code_05CFDF#11 { LDA #$CFFC }                                           ;was #$CFF0

fr32_showman.code_05BD7E#A { LDA #$CFFC }                                                ;was #$CFF0
fr32_showman.code_05BD7E#30 { LDA #$CFFC }                                               ;was #$CFF0

fr32_slaver2.code_05B864#14 { LDA #$EFFC }                                               ;was #$EFF0
fr32_slaver2.code_05B8B5#C { LDA #$EFFC }                                                ;was #$EFF0

fr39_kara.code_05C459#36 { LDA #$CFFC }                                                  ;was #$CFF0

fr39_lance.code_05C781#A { LDA #$CFFC }                                                  ;was #$CFF0
fr39_lance.code_05C781#5D { LDA #$CFFC }                                                 ;was #$CFF0

fr39_lily.code_05C5B6#C { LDA #$CFFC }                                                   ;was #$CFF0
fr39_lily.code_05C5B6#64 { LDA #$CFFC }                                                  ;was #$CFF0

dc31_kara.loc_05AFE7#4 { LDA #$CFFC }                                                    ;was #$CFF0
dc31_kara.loc_05AFE7#1A { LDA #$CFFC }                                                   ;was #$CFF0

dc31_rescuer.code_05AB5F#12 { LDA #$CFFC }                                               ;was #$CFF0
dc31_rescuer.code_05AB5F#59 { LDA #$CFFC }                                               ;was #$CFF0

game_over_sequence.GameOverSequence#5 { LDA #$FFFC }                                     ;was #$FFF0
game_over_sequence.DeathWakeupMessage#0 { LDA #$CFFC }                                   ;was #$CFF0
game_over_sequence.DeathWakeupUnmask#0 { LDA #$CFFC }                                    ;was #$CFF0

dc2F_adrift.code_059ABA#12 { LDA #$CFFC }                                                ;was #$CFF0
dc2F_adrift.code_059ABA#23 { LDA #$CFFC }                                                ;was #$CFF0
dc2F_adrift.code_059B3B#6 { LDA #$EFFC }                                                 ;was #$EFF0
dc2F_adrift.code_059C7A#20 { LDA #$CFFC }                                                ;was #$CFF0

gs2A_shira.code_059637#0 { LDA #$3008 }                                                  ;was #$7000

gs2C_crow_crew.code_058427#22 { LDA #$EFFC }                                             ;was #$EFF0
gs2C_crow_crew.code_058427#6B { LDA #$EFFC }                                             ;was #$EFF0

gs2C_descent.code_05817C#6 { LDA #$EFFC }                                                ;was #$EFF0
gs2C_descent.code_0581DD#3 { LDA #$EFFC }                                                ;was #$EFF0
gs2C_descent.code_0581DD#1A { LDA #$EFFC }                                               ;was #$EFF0

gs2E_crew2.code_0588F6#0 { LDA #$FFFC }                                                  ;was #$FFF0

gs2E_sleep.code_05865A#3 { LDA #$CFFC }                                                  ;was #$CFF0

gs2B_erik.code_0591F8#E { LDA #$EFFC }                                                   ;was #$EFF0
gs2B_erik.code_05927E#0 { LDA #$EFFC }                                                   ;was #$EFF0

gs2D_lance.code_058FE0#0 { LDA #$EFFC }                                                  ;was #$EFF0
gs2D_lance.code_058FE0#39 { LDA #$EFFC }                                                 ;was #$EFF0

gs2D_lily.code_058CA5#F { LDA #$CFFC }                                                   ;was #$CFF0
gs2D_lily.code_058CA5#54 { LDA #$EFFC }                                                  ;was #$EFF0
gs2D_lily.code_058CFF#8E { LDA #$EFFC }                                                  ;was #$EFF0

gs2D_mummy.code_058B38#6 { LDA #$CFFC }                                                  ;was #$CFF0

gw83_asp.code_0B95BE#0 { LDA #$0080 }                                                    ;was #$8000
gw83_asp.code_0B962D#0 { LDA #$0080 }                                                    ;was #$8000
gw83_asp.loc_0B97F0#0 { LDA #$0080 }                                                     ;was #$8000

gw8A_sand_fanger.loc_0B8073#5 { LDA #$FFFC }                                             ;was #$FFF0
gw8A_sand_fanger.code_0B81BE#10 { LDA #$EFFC }                                           ;was #$EFF0
gw8A_sand_fanger.code_0B81BE#1F { LDA #$EFFC }                                           ;was #$EFF0

gw83_lily.code_07B68B#E { LDA #$EFFC }                                                   ;was #$EFF0
gw83_lily.code_07B68B#66 { LDA #$EFFC }                                                  ;was #$EFF0

gw82_trail_intro.code_07B532#9 { LDA #$CFFC }                                            ;was #$CFF0
gw82_trail_intro.code_07B532#16 { LDA #$CFFC }                                           ;was #$CFF0

na4B_neil.code_05E844#2 { LDA #$CFFC }                                                   ;was #$CFF0
na4B_neil.code_05E844#12 { LDA #$CFFC }                                                  ;was #$CFF0
na4B_neil.code_05E844#36 { LDA #$CFFC }                                                  ;was #$CFF0

na4B_spirit.code_05F313#6 { LDA #$FFFC }                                                 ;was #$FFF0
na4B_spirit.code_05F313#13 { LDA #$FFFC }                                                ;was #$FFF0

na49_kara.code_05E01B#46 { LDA #$EFFC }                                                  ;was #$EFF0

na49_neil.code_05D89D#D { LDA #$CFFC }                                                   ;was #$CFF0
na49_neil.code_05D89D#9C { LDA #$CFFC }                                                  ;was #$CFF0

pyDD_mystic_statue.loc_08CE1D#0 { LDA #$FFFC }                                           ;was #$FFF0

pyCD_jackal.code_08B853#0 { LDA #$EFFC }                                                 ;was #$EFF0
pyCD_jackal.code_08B853#24 { LDA #$EFFC }                                                ;was #$EFF0
pyCD_jackal.code_08B893#20 { LDA #$CFFC }                                                ;was #$CFF0
pyCD_jackal.loc_08B921#0 { LDA #$CFFC }                                                  ;was #$CFF0
pyCD_jackal.code_08B956#0 { LDA #$EFFC }                                                 ;was #$EFF0
pyCD_jackal.code_08B956#8D { LDA #$EFFC }                                                ;was #$EFF0

pyCD_kara.code_08BD33#7A { LDA #$CFFC }                                                  ;was #$CFF0
pyCD_kara.code_08BD33#CD { LDA #$CFFC }                                                  ;was #$CFF0
pyCD_kara.code_08BE0F#18 { LDA #$CFFC }                                                  ;was #$CFF0

pyCD_puzzle.loc_08CBE2#14 { LDA #$CFFC }                                                 ;was #$CFF0
pyCD_puzzle.loc_08CBE2#21 { LDA #$CFFC }                                                 ;was #$CFF0
pyCD_puzzle.loc_08CC0B#3 { LDA #$EFFC }                                                  ;was #$EFF0
pyCD_puzzle.loc_08CC2B#83 { LDA #$EFFC }                                                 ;was #$EFF0
pyCD_puzzle.code_08CCB7#4 { LDA #$EFFC }                                                 ;was #$EFF0

sp5C_key_coffin.code_068FEE#13 { LDA #$CFFC }                                            ;was #$CFF0
sp5C_key_coffin.code_068FEE#9E { LDA #$CFFC }                                            ;was #$CFF0

sp5C_stone_coffin.loc_06925B#0 { LDA #$CFFC }                                            ;was #$CFF0
sp5C_stone_coffin.loc_06925B#C { LDA #$CFFC }                                            ;was #$CFF0
sp5C_stone_coffin.loc_06925B#30 { LDA #$CFFC }                                           ;was #$CFF0
sp5C_stone_coffin.loc_069297#2B { LDA #$CFFC }                                           ;was #$CFF0

sp5D_fountain.code_069412#0 { LDA #$CFFC }                                               ;was #$CFF0
sp5D_fountain.code_069412#D { LDA #$CFFC }                                               ;was #$CFF0
sp5D_fountain.code_069412#17 { LDA #$EFFC }                                              ;was #$EFF0
sp5D_fountain.code_069412#90 { LDA #$EFFC }                                              ;was #$EFF0

sp5A_monologue.code_068499#0 { LDA #$CFFC }                                              ;was #$CFF0
sp5A_monologue.code_0684B1#0 { LDA #$CFFC }                                              ;was #$CFF0

sp5B_lily.code_068696#0 { LDA #$CFFC }                                                   ;was #$CFF0
sp5B_lily.code_068696#6B { LDA #$CFFC }                                                  ;was #$CFF0

garden_crash_cutscene.code_03A0AD#0 { LDA #$FFFC }                                       ;was #$FFF0

sp58_descent_cutscene.code_068114#1A { LDA #$EFFC }                                      ;was #$EFF0

sp58_red_eye.code_068193#1F { LDA #$EFFC }                                               ;was #$EFF0

sg55_mystic_statue.loc_0ACE3F#6 { LDA #$FFFC }                                           ;was #$FFF0

sg55_viper.loc_0AD183#19 { LDA #$EFFC }                                                  ;was #$EFF0
sg55_viper.loc_0AD183#28 { LDA #$EFFC }                                                  ;was #$EFF0

attack_ability_system.loc_02B7D7#0 { COP [BranchIfPressed] ( #$0081, &WillAttackDispatch ) } ;was #$8001
attack_ability_system.WillAttackDispatch#6 { LDA #$0080 }                                ;was #$8000
attack_ability_system.loc_02B7FB#3 { COP [BranchIfNotPressed] ( #$0081, &code_02B7BD ) } ;was #$8001
attack_ability_system.loc_02B7FB#23 { COP [BranchIfNotPressed] ( #$0081, &AttackCleanup ) } ;was #$8001
attack_ability_system.loc_02B829#D { COP [BranchIfNotPressed] ( #$0081, &LaunchPsychoDash ) } ;was #$8001
attack_ability_system.loc_02B83D#5 { COP [BranchIfNotPressed] ( #$0081, &LaunchPsychoDash ) } ;was #$8001
attack_ability_system.loc_02B876#3 { COP [BranchIfNotPressed] ( #$0081, &code_02B7BD ) } ;was #$8001
attack_ability_system.loc_02B876#23 { COP [BranchIfNotPressed] ( #$0081, &AttackCleanup ) } ;was #$8001
attack_ability_system.loc_02B876#29 { COP [BranchIfPressed] ( #$0030, &AttackCleanup ) } ;was #$40B0
attack_ability_system.loc_02B8AA#D { COP [BranchIfNotPressed] ( #$0081, &LaunchDarkFriar ) } ;was #$8001
attack_ability_system.loc_02B8BE#5 { COP [BranchIfNotPressed] ( #$0081, &LaunchDarkFriar ) } ;was #$8001
attack_ability_system.loc_02BCD6#8 { COP [BranchIfPressed] ( #$0081, &DarkFriarDisableCollide ) } ;was #$8001
attack_ability_system.SpinDashMain#0 { LDA #$0080 }                                      ;was #$8000
attack_ability_system.loc_02C0DF#E { COP [BranchIfNotPressed] ( #$0081, &SpinDashAbort ) } ;was #$8001

combat_collision.ProcessDodgeCallbacks#6 { BIT #$0080 }                                  ;was #$8000

actor_execution.RunActors_Normal#C { LDA #$0080 }                                        ;was #$8000

inventory_menu.UseItemConfirm#0 { LDA #$C000 }                                           ;was #$C040
inventory_menu.ArrangeSourceLoop#5 { COP [BranchIfPressed] ( #$4000, &ArrangeCancelTab ) } ;was #$4040
inventory_menu.ArrangeCancelTab#2 { LDA #$4000 }                                         ;was #$4040
inventory_menu.DiscardCancelTab#0 { LDA #$4000 }                                         ;was #$4040
inventory_menu.loc_02E753#E { COP [BranchIfPressed] ( #$C000, &StatusConfirmExit ) }     ;was #$C040
inventory_menu.StatusConfirmExit#3 { LDA #$C000 }                                        ;was #$C040
inventory_menu.YesNoClearCursor#6 { LDA #$2060 }                                         ;was #$2040
inventory_menu.TabSelectionLoop#12 { COP [BranchIfPressed] ( #$6000, &TabCancel ) }      ;was #$6040
inventory_menu.TabClearCursor#6 { LDA #$2060 }                                           ;was #$2040

slider_glide.UnlockPlayerAfterGlide#3 { LDA #$CFFC }                                     ;was #$CFF0
slider_glide.UnlockPlayerAfterGlide#13 { LDA #$0080 }                                    ;was #$8000

sFA_diary_menu.DiaryTabSelectLoop#13 { COP [BranchIfPressed] ( #$8000, &DiaryTabConfirm ) } ;was #$0080
sFA_diary_menu.DiaryStartSlotLoop#1E { COP [BranchIfPressed] ( #$8000, &DiaryStartLoadConfirm ) } ;was #$0080
sFA_diary_menu.DiaryStartSlotLoop#24 { COP [BranchIfPressed] ( #$4000, &DiaryStartCancel ) } ;was #$8000
sFA_diary_menu.DiaryNewGameSettingsLoop#2 { COP [BranchIfPressed] ( #$8300, &DiarySettingsToggle ) } ;was #$0380
sFA_diary_menu.DiaryNewGameSettingsLoop#14 { COP [BranchIfPressed] ( #$4000, &DiaryNewGameCancel ) } ;was #$8000
sFA_diary_menu.DiarySettingsToggle#0 { LDA #$8300 }                                      ;was #$0380
sFA_diary_menu.DiarySettingsToggle#24 { LDA #$8300 }                                     ;was #$0380
sFA_diary_menu.DiarySettingsToggleButtonType#19 { LDA #$8300 }                           ;was #$0380
sFA_diary_menu.DiarySettingsRow0StartGame#0 { COP [BranchIfPressed] ( #$8000, &DiaryNewGameStart ) } ;was #$0080
sFA_diary_menu.DiarySndBtnSlotLoop#E { COP [BranchIfPressed] ( #$8000, &DiarySndBtnSlotConfirm ) } ;was #$0080
sFA_diary_menu.DiarySndBtnSlotLoop#14 { COP [BranchIfPressed] ( #$4000, &DiarySndBtnCancel ) } ;was #$8000
sFA_diary_menu.DiarySndBtnEditLoop#2 { COP [BranchIfPressed] ( #$8300, &DiarySndBtnOptionToggle ) } ;was #$0380
sFA_diary_menu.DiarySndBtnEditLoop#14 { COP [BranchIfPressed] ( #$4000, &DiarySndBtnEditCancel ) } ;was #$8000
sFA_diary_menu.DiarySndBtnOptionToggle#1E { LDA #$8300 }                                 ;was #$0380
sFA_diary_menu.DiarySndBtnToggleButtonType#19 { LDA #$8300 }                             ;was #$0380
sFA_diary_menu.DiarySndBtnRow0SaveChanges#0 { COP [BranchIfPressed] ( #$8000, &DiarySndBtnSaveConfirm ) } ;was #$0080
sFA_diary_menu.DiaryCopySourceLoop#1B { COP [BranchIfPressed] ( #$8000, &DiaryCopySourceConfirm ) } ;was #$0080
sFA_diary_menu.DiaryCopySourceLoop#21 { COP [BranchIfPressed] ( #$4000, &DiaryCopyCancel ) } ;was #$8000
sFA_diary_menu.DiaryCopyCancel#3 { LDA #$4000 }                                          ;was #$8000
sFA_diary_menu.DiaryCopyEmptyFound#13 { COP [BranchIfPressed] ( #$8000, &DiaryCopyExecute ) } ;was #$0080
sFA_diary_menu.DiaryCopyEmptyFound#19 { COP [BranchIfPressed] ( #$4000, &DiaryCopyTargetCancel ) } ;was #$8000
sFA_diary_menu.DiaryEraseInputLoop#E { COP [BranchIfPressed] ( #$8000, &DiaryEraseSlotConfirm ) } ;was #$0080
sFA_diary_menu.DiaryEraseInputLoop#14 { COP [BranchIfPressed] ( #$4000, &DiaryEraseCancel ) } ;was #$8000
sFA_diary_menu.DiaryEraseDecline#0 { LDA #$4000 }                                        ;was #$8000
sFA_diary_menu.DiaryCursorNav_noref#6 { COP [BranchIfPressed] ( #$0020, &DiaryCursorCancel ) } ;was #$6040

MenuSelectionHandler.MenuSelection_PollLoop#9 { BIT #$CF00 }                             ;was #$CF80
MenuSelectionHandler.MenuSelection_PollLoop#F { LDA #$CFFC }                             ;was #$CFF0
MenuSelectionHandler.loc_03E87F#0 { BIT #$8000 }                                         ;was #$8080

item_use_system.loc_03841B#B { LDA #$0008 }                                              ;was #$4000
item_use_system.ItemUseEpilogue#8 { LDA #$0008 }                                         ;was #$4000
item_use_system.loc_0389D3#0 { LDA #$CFFC }                                              ;was #$CFF0
item_use_system.loc_038C0E#0 { LDA #$CFFC }                                              ;was #$CFF0
item_use_system.loc_039FE4#34 { LDA #$CFFC }                                             ;was #$CFF0
item_use_system.loc_03A03B#18 { LDA #$CFFC }                                             ;was #$CFF0

GlobalInputHandler.GlobalInputHandler#31 { BIT #$0008 }                                  ;was #$4000

sFC_title_start_handler.TitleStartDelayedInit#0 { LDA #$FFFC }                           ;was #$FFF0
sFC_title_start_handler.TitleStartPollInit#0 { LDA #$FFFC }                              ;was #$FFF0

sFB_boot_logo.BootLogoInit#1B { LDA #$FFFC }                                             ;was #$FFF0

sE6_gaia.DarkSpaceExit#0 { LDA #$FFFC }                                                  ;was #$FFF0
sE6_gaia.GaiaDialogueEntry#0 { LDA #$FFFC }                                              ;was #$FFF0
sE6_gaia.GaiaDialogueEntry#9 { LDA #$FFFC }                                              ;was #$FFF0
sE6_gaia.GaiaHealAndHints#C { LDA #$FFFC }                                               ;was #$FFF0
sE6_gaia.GaiaSavePrompt#0 { LDA #$FFFC }                                                 ;was #$FFF0
sE6_gaia.GaiaThenRest#C { LDA #$FFFC }                                                   ;was #$FFF0
sE6_gaia.AbilityAcquisitionDispatch#0 { LDA #$FFFC }                                     ;was #$FFF0
sE6_gaia.AbilityGrantFanfareDone#1A { LDA #$FFFC }                                       ;was #$FFF0
sE6_gaia.loc_08EFAD#14 { LDA #$FFFC }                                                    ;was #$FFF0
sE6_gaia.AuraItemInventoryFull#E { LDA #$FFFC }                                          ;was #$FFF0
sE6_gaia.FreedanTransformDialogue#8 { LDA #$FFFC }                                       ;was #$FFF0
sE6_gaia.FreedanTransformDialogue#11 { LDA #$FFFC }                                      ;was #$FFF0
sE6_gaia.WillRevertNotWillPrompt#0 { LDA #$FFFC }                                        ;was #$FFF0
sE6_gaia.WillRevertNotWillPrompt#9 { LDA #$FFFC }                                        ;was #$FFF0
sE6_gaia.ShadowTransformDialogue#E { LDA #$FFFC }                                        ;was #$FFF0
sE6_gaia.ShadowTransformDialogue#17 { LDA #$FFFC }                                       ;was #$FFF0

WorldMapController.WorldMapControllerEntry#1D { LDA #$FFFC }                             ;was #$FFF0

music_actors.MusicJingleAfterSpawn#16 { LDA #$FFFC }                                     ;was #$FFF0
music_actors.MusicJingleSpcReady#0 { LDA #$FFFC }                                        ;was #$FFF0

statue_inventory_reward.StatueRewardEntry#0 { LDA #$FFFC }                               ;was #$FFF0

warps_interaction.loc_02A7CE#16 { LDA #$CFFC }                                           ;was #$CFF0
warps_interaction.loc_02A83F#18 { LDA #$CFFC }                                           ;was #$CFF0

unused_mode7_boss.loc_09AC17#0 { LDA #$FFFC }                                            ;was #$FFF0
unused_mode7_boss.loc_09AC17#2D { LDA #$FFFC }                                           ;was #$FFF0

ir29_castoth.loc_0A9B17#1F { LDA #$EFFC }                                                ;was #$EFF0
ir29_castoth.loc_0A9B17#3A { LDA #$EFFC }                                                ;was #$EFF0

ir1D_monologue.code_09D02E#9 { LDA #$CFFC }                                              ;was #$CFF0
ir1D_monologue.code_09D02E#16 { LDA #$CFFC }                                             ;was #$CFF0

ir1C_kara.code_09CEB7#0 { LDA #$CFFC }                                                   ;was #$CFF0

ir29_transform.loc_09CF98#0 { LDA #$EFFC }                                               ;was #$EFF0
ir29_transform.loc_09CF98#1A { LDA #$CFFC }                                              ;was #$CFF0
ir29_transform.loc_09CF98#27 { LDA #$CFFC }                                              ;was #$CFF0
ir29_transform.loc_09CFE5#0 { LDA #$EFFC }                                               ;was #$EFF0

ir1C_lily.code_09CA02#6 { LDA #$CFFC }                                                   ;was #$CFF0
ir1C_lily.code_09CA02#1B { LDA #$CFFC }                                                  ;was #$CFF0
ir1C_lily.code_09CA54#50 { LDA #$CFFC }                                                  ;was #$CFF0

ir1D_wind_melody.loc_09C5C7#0 { LDA #$EFFC }                                             ;was #$EFF0

ir1E_cliff_slide_trigger.code_09C4ED#0 { LDA #$EFFC }                                    ;was #$EFF0
ir1E_cliff_slide_trigger.code_09C508#8 { LDA #$EFFC }                                    ;was #$EFF0

ir25_ceiling_tile.code_09C33E#E { LDA #$CFFC }                                           ;was #$CFF0
ir25_ceiling_tile.code_09C38D#9 { LDA #$CFFC }                                           ;was #$CFF0

mu67_vampires.code_0AF27E#8 { LDA #$EFFC }                                               ;was #$EFF0
mu67_vampires.loc_0AF2A2#0 { LDA #$EFFC }                                                ;was #$EFF0

mu67_neil_lily.code_06A757#0 { LDA #$FFFC }                                              ;was #$FFF0

mu67_bomb.code_06A478#B { LDA #$CFFC }                                                   ;was #$CFF0
mu67_bomb.code_06A478#49 { LDA #$CFFC }                                                  ;was #$CFF0

mu67_erik.code_06A2EF#0 { LDA #$EFFC }                                                   ;was #$EFF0

mu66_rama_spirits.code_069E3F#7D { LDA #$EFFC }                                          ;was #$EFF0

mu66_altar_dialog.code_069C88#11 { LDA #$CFFC }                                          ;was #$CFF0
mu66_altar_dialog.code_069C88#1E { LDA #$CFFC }                                          ;was #$CFF0

mu66_altar1.code_069C2D#1E { LDA #$CFFC }                                                ;was #$CFF0

mu63_spirits.code_0699CA#1D { LDA #$CFFC }                                               ;was #$CFF0
mu63_spirits.code_0699CA#DC { LDA #$CFFC }                                               ;was #$CFF0
mu63_spirits.code_069AC1#15 { LDA #$CFFC }                                               ;was #$CFF0
mu63_spirits.code_069AC1#D4 { LDA #$CFFC }                                               ;was #$CFF0

sE9_mansion_intro.code_08FC6D#12 { LDA #$EFFC }                                          ;was #$EFF0
sE9_mansion_intro.code_08FC6D#1F { LDA #$EFFC }                                          ;was #$EFF0

nvAE_kara.code_089521#18 { LDA #$CFFC }                                                  ;was #$CFF0
nvAE_kara.code_089521#3E { LDA #$CFFC }                                                  ;was #$CFF0

nvAD_kara.code_088ACA#1F { LDA #$CFFC }                                                  ;was #$CFF0
nvAD_kara.code_088ACA#2C { LDA #$CFFC }                                                  ;was #$CFF0

nvAC_hamlet.code_08879C#16 { LDA #$CFFC }                                                ;was #$CFF0

nvAC_kara.code_08805A#30 { LDA #$CFFC }                                                  ;was #$CFF0
nvAC_kara.code_08805A#3D { LDA #$CFFC }                                                  ;was #$CFF0
nvAC_kara.code_0880D6#0 { LDA #$CFFC }                                                   ;was #$CFF0
nvAC_kara.code_088152#B { LDA #$CFFC }                                                   ;was #$CFF0

mtA5_mushroom_drop_gate_a.code_07E846#B { LDA #$EFFC }                                   ;was #$EFF0
mtA5_mushroom_drop_gate_a.code_07E846#48 { LDA #$EFFC }                                  ;was #$EFF0

mtA5_mushroom_drop_gate_b.code_07E899#B { LDA #$EFFC }                                   ;was #$EFF0
mtA5_mushroom_drop_gate_b.code_07E899#60 { LDA #$EFFC }                                  ;was #$EFF0

mtA0_intro.code_07E760#9 { LDA #$CFFC }                                                  ;was #$CFF0
mtA0_intro.code_07E760#16 { LDA #$CFFC }                                                 ;was #$CFF0

mtA2_mushroom_drop_gate.code_07E7F3#B { LDA #$EFFC }                                     ;was #$EFF0
mtA2_mushroom_drop_gate.code_07E7F3#48 { LDA #$EFFC }                                    ;was #$EFF0

gw8B_lance_lily.code_07B7A3#0 { LDA #$CFFC }                                             ;was #$CFF0
gw8B_lance_lily.e_gw8B_lily#0 { LDA #$CFFC }                                             ;was #$CFF0
gw8B_lance_lily.e_gw8B_lily#50 { LDA #$CFFC }                                            ;was #$CFF0

wa7F_lily.code_07B1DB#4 { LDA #$CFFC }                                                   ;was #$CFF0

wa79_lance.code_07AC7F#18 { LDA #$CFFC }                                                 ;was #$CFF0

wa7A_lance.code_07AAF8#10 { LDA #$EFFC }                                                 ;was #$EFF0
wa7A_lance.code_07AAF8#23 { LDA #$EFFC }                                                 ;was #$EFF0
wa7A_lance.code_07AB34#0 { LDA #$CFFC }                                                  ;was #$CFF0
wa7A_lance.code_07AB34#2F { LDA #$CFFC }                                                 ;was #$CFF0

wa79_kara.code_07A5CB#3 { LDA #$CFFC }                                                   ;was #$CFF0
wa79_kara.code_07A5CB#10 { LDA #$CFFC }                                                  ;was #$CFF0

wa78_glass_game.code_078FEB#8F { LDA #$CFFC }                                            ;was #$CFF0
wa78_glass_game.code_078FEB#D4 { LDA #$CFFC }                                            ;was #$CFF0
wa78_glass_game.loc_0790D0#8 { LDA #$CFFC }                                              ;was #$CFF0
wa78_glass_game.loc_0790D0#44 { LDA #$CFFC }                                             ;was #$CFF0
wa78_glass_game.loc_079125#8 { LDA #$CFFC }                                              ;was #$CFF0
wa78_glass_game.loc_079125#48 { LDA #$CFFC }                                             ;was #$CFF0
wa78_glass_game.loc_07917E#8 { LDA #$CFFC }                                              ;was #$CFF0
wa78_glass_game.loc_07917E#3A { LDA #$CFFC }                                             ;was #$CFF0
wa78_glass_game.loc_0791C9#8 { LDA #$CFFC }                                              ;was #$CFF0
wa78_glass_game.loc_0791C9#60 { LDA #$CFFC }                                             ;was #$CFF0
wa78_glass_game.code_079637#13 { LDA #$EFFC }                                            ;was #$EFF0
wa78_glass_game.code_079637#37 { LDA #$EFFC }                                            ;was #$EFF0

wa7D_glass_opponent.code_078D8F#C { LDA #$CFFC }                                         ;was #$CFF0
wa7D_glass_opponent.code_078D8F#1E { LDA #$CFFC }                                        ;was #$CFF0
wa7D_glass_opponent.code_078DBF#0 { LDA #$CFFC }                                         ;was #$CFF0
wa7D_glass_opponent.code_078DDC#4 { LDA #$CFFC }                                         ;was #$CFF0
wa7D_glass_opponent.code_078DF0#4 { LDA #$CFFC }                                         ;was #$CFF0

wa78_intro.code_078003#B { LDA #$CFFC }                                                  ;was #$CFF0
wa78_intro.code_078003#82 { LDA #$CFFC }                                                 ;was #$CFF0

na4B_lily.code_05EFEC#3E { LDA #$CFFC }                                                  ;was #$CFF0

na4B_buried_tile.code_05E64A#13 { LDA #$EFFC }                                           ;was #$EFF0

fr32_kara.code_05B053#12 { LDA #$CFFC }                                                  ;was #$CFF0
fr32_kara.code_05B053#41 { LDA #$CFFC }                                                  ;was #$CFF0
fr32_kara.code_05B0B8#13 { LDA #$CFFC }                                                  ;was #$CFF0
fr32_kara.code_05B0B8#38 { LDA #$CFFC }                                                  ;was #$CFF0

it1B_trial.code_04F898#7 { LDA #$CFFC }                                                  ;was #$CFF0
it1B_trial.code_04F898#14 { LDA #$CFFC }                                                 ;was #$CFF0
it1B_trial.loc_04F91E#0 { LDA #$FFFC }                                                   ;was #$FFF0
it1B_trial.loc_04F91E#D { LDA #$FFFC }                                                   ;was #$FFF0

it1A_lily.code_04F444#1A { LDA #$CFFC }                                                  ;was #$CFF0
it1A_lily.code_04F444#2C { LDA #$CFFC }                                                  ;was #$CFF0

it15_lola.code_04F0CC#3 { LDA #$CFFC }                                                   ;was #$CFF0

it17_lily.code_04E61E#7 { LDA #$CFFC }                                                   ;was #$CFF0

it15_lily.code_04E2B9#6 { LDA #$CFFC }                                                   ;was #$CFF0
it15_lily.code_04E2B9#13 { LDA #$2008 }                                                  ;was #$6000
it15_lily.code_04E2E6#5 { LDA #$EFFC }                                                   ;was #$EFF0
it15_lily.code_04E2E6#6A { LDA #$EFFC }                                                  ;was #$EFF0
it15_lily.code_04E2E6#8B { LDA #$CFFC }                                                  ;was #$CFF0

it15_kara.loc_04E0F1#19 { LDA #$CFFC }                                                   ;was #$CFF0

sc01_house_intro.code_04BCF4#F { LDA #$CFFC }                                            ;was #$CFF0
sc01_house_intro.code_04BCF4#1C { LDA #$CFFC }                                           ;was #$CFF0

sc02_entry.code_04BE3B#9 { LDA #$CFFC }                                                  ;was #$CFF0
sc02_entry.code_04BE3B#16 { LDA #$CFFC }                                                 ;was #$CFF0

sc02_erik.code_04B8B4#24 { LDA #$CFFC }                                                  ;was #$CFF0
sc02_erik.code_04B8B4#43 { LDA #$CFFC }                                                  ;was #$CFF0
sc02_erik.code_04B8B4#4D { LDA #$CFFC }                                                  ;was #$CFF0
sc02_erik.code_04B8B4#66 { LDA #$CFFC }                                                  ;was #$CFF0

sc02_seth.code_04B4BD#0 { LDA #$CFFC }                                                   ;was #$CFF0
sc02_seth.code_04B4BD#13 { LDA #$CFFC }                                                  ;was #$CFF0

sc02_lance.code_04B087#3F { LDA #$CFFC }                                                 ;was #$CFF0
sc02_lance.code_04B087#92 { LDA #$CFFC }                                                 ;was #$CFF0
sc02_lance.code_04B087#C5 { LDA #$CFFC }                                                 ;was #$CFF0

sc06_lily.code_04AAFC#16 { LDA #$CFFC }                                                  ;was #$CFF0
sc06_lily.code_04AAFC#86 { LDA #$FFFC }                                                  ;was #$FFF0
sc06_lily.code_04ABFE#0 { LDA #$EFFC }                                                   ;was #$EFF0

sc02_card.code_04B000#7 { LDA #$CFFC }                                                   ;was #$CFF0

sc06_kara_return.code_04A5B2#12 { LDA #$CFFC }                                           ;was #$CFF0
sc06_kara_return.code_04A5B2#4C { LDA #$CFFC }                                           ;was #$CFF0
sc06_kara_return.code_04A695#52 { LDA #$CFFC }                                           ;was #$CFF0

sc06_monologue.code_04A47B#0 { LDA #$EFFC }                                              ;was #$EFF0
sc06_monologue.code_04A4B4#0 { LDA #$CFFC }                                              ;was #$CFF0
sc06_monologue.code_04A4B4#10 { LDA #$CFFC }                                             ;was #$CFF0

sc06_main_soldier.code_04A386#0 { LDA #$CFFC }                                           ;was #$CFF0

sc06_hamlet.code_04A1DA#16 { LDA #$CFFC }                                                ;was #$CFF0
sc06_hamlet.code_04A1DA#2B { LDA #$CFFC }                                                ;was #$CFF0
sc06_hamlet.code_04A238#0 { LDA #$CFFC }                                                 ;was #$CFF0

sc06_kara.code_049DAF#A2 { LDA #$CFFC }                                                  ;was #$CFF0

sc06_lola.code_049934#1A { LDA #$CFFC }                                                  ;was #$CFF0
sc06_lola.loc_0499AA#6 { LDA #$FFFC }                                                    ;was #$FFF0
sc06_lola.code_0499C5#4 { LDA #$CFFC }                                                   ;was #$CFF0

sc06_bill.code_0492A3#47 { LDA #$CFFC }                                                  ;was #$CFF0
sc06_bill.code_0492A3#A0 { LDA #$CFFC }                                                  ;was #$CFF0
sc06_bill.code_04938C#0 { LDA #$CFFC }                                                   ;was #$CFF0
sc06_bill.loc_0493C2#10 { LDA #$CFFC }                                                   ;was #$CFF0
sc06_bill.code_0493F5#7 { LDA #$CFFC }                                                   ;was #$CFF0

sc08_erik.code_048D98#31 { LDA #$CFFC }                                                  ;was #$CFF0

sc01_jar_door.code_048A12#3 { LDA #$CFFC }                                               ;was #$CFF0
sc01_jar_door.code_048A12#15 { LDA #$CFFC }                                              ;was #$CFF0

sc08_priest.code_048AA3#0 { LDA #$CFFC }                                                 ;was #$CFF0

system_init.SystemInitConstants#66 { #$4008 }                                            ;was #$8000
system_init.SystemInitConstants#6A { #$8080 }                                            ;was #$0080
system_init.SystemInitConstants#6E { #$0040 }                                            ;was #$4000
system_init.SystemInitConstants#72 { #$0004 }                                            ;was #$0040
