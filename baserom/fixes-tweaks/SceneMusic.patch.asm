; ==============================================================================
; SceneMusic - music numbers and one display mode in the scene table
; ==============================================================================
; What it does: Changes the music number of nine scenes and the display mode of
;   scene $41 (#00 to #11). The track itself (the pointer) stays the same.
; Vanilla behavior: The old number is given at the end of each line.
; Hooks (overrides): 10 places, as label#offset/length (hex) or label! for a whole string.
; ==============================================================================

---------------------------------------------

scene_meta.scene_meta_0003#3 { #1C }                         ;was #1D
scene_meta.scene_meta_0004#3 { #1C }                         ;was #1D
scene_meta.scene_meta_0005#3 { #1C }                         ;was #1D
scene_meta.scene_meta_0006#3 { #1C }                         ;was #1D
scene_meta.scene_meta_0007#3 { #1C }                         ;was #1D
scene_meta.scene_meta_0008#3 { #1C }                         ;was #1D
scene_meta.scene_meta_001B#3 { #06 }                         ;was #04
scene_meta.scene_meta_003C#3 { #04 }                         ;was #06
scene_meta.scene_meta_0041#1 { #11 }                         ;was #00
scene_meta.scene_meta_00FC#3 { #1F }                         ;was #14
