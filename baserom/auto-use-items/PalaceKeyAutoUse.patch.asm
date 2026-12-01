; ==============================================================================
; Seaside Palace Key auto-use (scene $5A) - door actor + scene spawn
; ==============================================================================
; What it does: Adds a palace door interact actor in scene $5A. With Palace Key
;   (#10) or key_item_flags+1 bit $20 set, interact runs the normal item-use script through ItemUseStub;
;   otherwise it shows the door description.
; Vanilla behavior: Palace Key use only from inventory at tiles ($08,$07)-($0A,$08)
;   in scene $5A via UseItem_SeasidePalaceKey; no standalone door actor in scene table.
; Hooks (overrides): scene_actors.scene_5A_actors+= appends sp5A_door spawn.
; Adds: sp5A_door actor-def (flag word #$0138, WaitOnFlagWord); A=#&UseItem_SeasidePalaceKey
;   then JML ItemUseStub on use path.
; Depends on: !key_item_flags $0B58 (collectible-system); ItemUseStub;
;   item_use_system UseItem_SeasidePalaceKey handler.
; State: Flag word #$0138 door opened; key_item_flags+1 $0020 Palace Key bit;
;   item #10; scene $5A spawn on the approach to the door at tile (#09,#07).
; Hazards/notes: COP interact path; BranchIfHasItem / flag bit mirror auto-use
;   pattern from key_item_core.
; ==============================================================================

!key_item_flags      0B58

------------------------------------------------

sp5A_door [
  actor-def < #00, #00, #30, {
    COP [BranchOnFlagWord] ( #0138, #01, &sp5A_door_die )
    ; Will stops at Y=$0080. Keep the trigger in front and within talk range.
    COP [NudgePosition] ( #00, #04 )
    LDA #$0200
    TSB $12
    COP [SetInteractHandler] ( &sp5A_door_interact )
    COP [WaitOnFlagWord] ( #0138, #01 )

  sp5A_door_die:
    COP [Die]

  sp5A_door_interact:
    LDA $key_item_flags+1
    BIT #$0020
    BNE sp5A_door_use
    COP [BranchIfHasItem] ( #10, &sp5A_door_use )
    COP [PrintDialogString] ( &sp5A_door_interact_str )
    RTL

  sp5A_door_use:
    LDA #&UseItem_SeasidePalaceKey
    JML $@ItemUseStub
  } >
]

sp5A_door_interact_str `[DEF]What a strange door...[END]`

scene_actors.scene_5A_actors+= [
  actor-spawn < #09, #07, #00, @sp5A_door >
]