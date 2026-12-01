?INCLUDE 'sEA_solid_arm'

!herbCapacity      0B5C
!herbRefillPending 0B5D
!gemCount          0AD6
!joypadMaskStd 065A
!gfxCacheIdxA  0648
!gfxCacheIdxB  064A

sEA_solid_arm.loc_08FA06! {
    LDA #$EFFC
    TSB $joypadMaskStd
    COP [FadeThenStartMusic] ( #1B )
    COP [WaitWord] ( #$0120 )
    COP [PrintDialogString] ( &dialogstring_08FBC8 )

    ; The Herb reward from Gem, the ground pickup in Freesia, and the ten chests.
    COP [SetFlagByte] ( #E9 )
    COP [SetFlagByte] ( #53 )
    COP [SetFlagWord] ( #$0201 )
    COP [SetFlagWord] ( #$0205 )
    COP [SetFlagWord] ( #$0206 )
    COP [SetFlagWord] ( #$0209 )
    COP [SetFlagWord] ( #$020B )
    COP [SetFlagWord] ( #$0210 )
    COP [SetFlagWord] ( #$021B )
    COP [SetFlagWord] ( #$021E )
    COP [SetFlagWord] ( #$0225 )
    COP [SetFlagWord] ( #$022D )

    SEP #$20
    LDA #$0C
    STA $herbCapacity
    LDA #$01
    STA $herbRefillPending
    REP #$20
    JSL $@TryPendingHerbRefill
    LDA #$03E7            ; Full Dark Power (999).
    STA $gemCount
    LDA #$0202
    STA $gfxCacheIdxA
    LDA #$0404
    STA $gfxCacheIdxB
    COP [QueueMapChange] ( #E3, #$0280, #$01A0, #80, #$2310 )
    COP [Die]
}
