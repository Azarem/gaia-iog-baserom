; ==============================================================================
; ScriptBank - keep the script bank when an actor script is suspended
; ==============================================================================
; What it does: Stores the bank of the script in $02 next to its address in $00,
;   in every COP handler that saves a resume address, and in the Pyramid
;   teleporter, which saves and restores the entry of an actor on the stack.
; Vanilla behavior: Only the 16-bit address is stored; the bank stays as it was.
;   That works as long as a script and its caller are in the same bank.
; Needed for: Actor blocks that the rebuild places in another bank (movable).
; Hooks (overrides): 24 places, as label#offset/length (hex) or label! for a whole string.
; ==============================================================================

---------------------------------------------

cop_handlers_palette.loc_009370#A/0 {
    LDA $0C
    STA $02
}
cop_handlers_palette.PaletteStartLoop#22/0 {
    LDA $0C
    STA $02
}

cop_handlers_sprite.SetTileStreamAnim#14/0 {
    LDA $0C
    STA $02
}
cop_handlers_sprite.StageSpriteFrame#B/0 {
    LDA $0C
    STA $02
}
cop_handlers_sprite.StageSpriteMoveX#1B/0 {
    LDA $0C
    STA $02
}
cop_handlers_sprite.StageSpriteMoveY#1B/0 {
    LDA $0C
    STA $02
}
cop_handlers_sprite.StageSpriteMoveXY#2B/0 {
    LDA $0C
    STA $02
}
cop_handlers_sprite.StageSpriteLoop#16/0 {
    LDA $0C
    STA $02
}
cop_handlers_sprite.StageSpriteLoopMoveX#26/0 {
    LDA $0C
    STA $02
}
cop_handlers_sprite.StageSpriteLoopMoveY#26/0 {
    LDA $0C
    STA $02
}
cop_handlers_sprite.StageSpriteLoopMoveXY#36/0 {
    LDA $0C
    STA $02
}
cop_handlers_sprite.StageSprAndHitbox#11/0 {
    LDA $0C
    STA $02
}

cop_handlers_player_sprite.StagePlayerSprite#F/0 {
    LDA $0C
    STA $02
}
cop_handlers_player_sprite.StagePlayerMoveX#1F/0 {
    LDA $0C
    STA $02
}
cop_handlers_player_sprite.StagePlayerMoveY#1F/0 {
    LDA $0C
    STA $02
}
cop_handlers_player_sprite.StagePlayerMoveXY#2F/0 {
    LDA $0C
    STA $02
}
cop_handlers_player_sprite.StagePlayerSprWall#39/0 {
    LDA $0C
    STA $02
}
cop_handlers_player_sprite.StagePlayerSprFromDP#E/0 {
    LDA $0C
    STA $02
}

cop_handlers_script_control.SetEntryHere#5/0 {
    LDA $0C
    STA $02
}

cop_handlers_movement.loc_008ED9#11/0 {
    LDA $0C
    STA $02
}
cop_handlers_movement.loc_008FD5#0/0 {
    LDA $0C
    STA $02
}

cop_handlers_effects.loc_009BFD#36/0 {
    LDA $0C
    STA $02
}

pyDD_teleporter.loc_0BAE99#36/0 {
    LDA $02
    PHA
}
pyDD_teleporter.loc_0BAE99#42/0 {
    STA $02
    PLA
}
