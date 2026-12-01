?INCLUDE 'item_use_system'

!playerMaxHp  0ACA
!playerHp     0ACE
!hpToHeal     0B22

item_use_system.code_03889A! {
    COP [PrintDialogString] ( &dialogstring_0388E9 )
    LDA $playerMaxHp
    SEC
    SBC $playerHp
    AND #$00FF
    STA $hpToHeal
    JSR $&RemoveEquippedItem
    RTS
}
