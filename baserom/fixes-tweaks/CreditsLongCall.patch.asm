; ==============================================================================
; CreditsLongCall - call CreditPositionLookup from any bank
; ==============================================================================
; What it does: Turns the JSR calls of CreditPositionLookup into JSL and its RTS
;   into RTL.
; Vanilla behavior: JSR/RTS; all callers are in the same bank as the routine.
; Needed for: Credits blocks that the rebuild places in another bank (movable).
; Hooks (overrides): 37 places, as label#offset/length (hex) or label! for a whole string.
; ==============================================================================

---------------------------------------------

CreditPositionLookup.CreditPositionLookup#1C { RTL }         ;was RTS

sF7_credits_player.code_09E013#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup

sF7_credits_misc_timeline.code_09E65D#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E68D#D/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E6A5#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E6C0#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E6DB#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E6F6#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E711#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E72C#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E747#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E762#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E77D#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E798#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E7B3#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E7CE#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E7E9#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E804#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E81F#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E83A#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E855#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E870#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E88B#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E8A6#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_misc_timeline.code_09E8C1#8/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup

sF7_credits_npc_a.code_09E291#3/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_npc_a.code_09E2DC#3/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_npc_a.code_09E2F9#3/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup

sF7_credits_npc_b.code_09E431#3/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_npc_b.code_09E456#3/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup

sF7_credits_npc_c.code_09E4E8#3/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_npc_c.code_09E52A#3/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup

sF7_credits_npc_d.code_09E59C#3/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup
sF7_credits_npc_d.code_09E5B9#3/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup

sF7_credits_npc_e.code_09E612#3/3 { JSL $@CreditPositionLookup } ;was JSR $&CreditPositionLookup

sF7_credits.code_09E62F#3/3 { JSL $@CreditPositionLookup }   ;was JSR $&CreditPositionLookup
sF7_credits.code_09E637#3/3 { JSL $@CreditPositionLookup }   ;was JSR $&CreditPositionLookup
