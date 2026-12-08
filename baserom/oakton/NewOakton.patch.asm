

OverworldExitNotScene1C! {
    CMP #$0030
    BNE OverworldExitNotScene30
    JMP $&OverworldExitOakton
}

OverworldExitNotScene30 {
    CMP #$0032
    BNE OverworldExitNotScene32
    JMP $&OverworldExitFreejia
}

OverworldExitFreejia- {
  OverworldExitOakton:
    COP [BranchIfPlayerInAbsTiles] ( #14, #00, #16, #01, &OverworldExitOaktonStage )
    RTL 
    
  OverworldExitOaktonStage:
    LDA #$0000
    STA $0D60
    COP [StageWorldMapChoice] ( #$0254, #$035D, #09 )
    JMP $&OverworldExitFinalize
}


warp_def_30! [
  warp-def < [
    scene-warp < #1C, #07, #01, #02, #31, #$0028, #$00C0, #00, #$1100 >
  ], [
  ] >
]

scene_30_actors! [
  actor-spawn < #15, #0A, #02, @player_character.PlayerCharacterDef >
  actor-spawn < #00, #00, #00, @camera_scroll_controller >
  actor-spawn < #11, #11, #00, @camera_scroll.ScrollCameraTrack >
  actor-spawn < #00, #01, #00, @scene_flag_init >
  actor-spawn < #17, #06, #00, @dc30_dog >
  actor-spawn < #16, #06, #00, @dc30_kara >
  actor-spawn < #1F, #0A, #09, @hidden_red_jewel >
  actor-spawn < #0D, #09, #00, @oakton_door >
  actor-spawn < #1C, #09, #00, @oakton_door >
  actor-spawn < #2C, #07, #00, @oakton_door >
  actor-spawn < #00, #01, #00, @overworld_exit >
  actor-spawn < #22, #15, #00, @hidden_seths_jewel >
]

warp_def_31! [
  warp-def < [
    scene-warp < #02, #0D, #02, #01, #30, #$01C0, #$0090, #03, #$2300 >
  ], [
  ] >
]