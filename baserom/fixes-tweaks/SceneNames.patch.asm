; ==============================================================================
; SceneNames - no trailing space in scene names
; ==============================================================================
; What it does: Removes the space at the end of nine scene names.
; Vanilla behavior: These nine names end in a space; the others do not.
; Related: SceneTitles.patch.asm.
; Hooks (overrides): 9 places, as label#offset/length (hex) or label! for a whole string.
; ==============================================================================

---------------------------------------------

scene_actors.scene_04_actors_value! `Erik's House`
scene_actors.scene_05_actors_value! `Seth's House`
scene_actors.scene_06_actors_value! `Will's House`
scene_actors.scene_0A_actors_value! `Edward's Castle`
scene_actors.scene_0B_actors_value! `Edward's Prison`
scene_actors.scene_32_actors_value! `City of Freejia`
scene_actors.scene_49_actors_value! `Neil's Cottage`
scene_actors.scene_4B_actors_value! `Nazca Plain`
scene_actors.scene_9D_actors_value! `Shrine`
