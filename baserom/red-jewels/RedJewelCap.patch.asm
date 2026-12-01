?INCLUDE 'save_system'
?INCLUDE 'awBF_spirit_guide'
?INCLUDE 'wa7D_glass_opponent'
?INCLUDE 'wa79_kara'

!creditedRedJewels 0AB0

; A is the 16-bit packed BCD total. CMP compares packed BCD in numeric order.
StoreCreditedRedJewels {
    CMP #$0051
    BCC StoreRedJewelTotal
    LDA #$0051
  StoreRedJewelTotal:
    STA $creditedRedJewels
    RTL
}

; Normalize older diaries after the save checksum and copy both succeed.
save_system.loc_03D979! {
    LDA $306200, X
    STA $0A00, Y
    INX
    INX
    INY
    INY
    CPY #$01FC
    BNE loc_03D979
    LDA $creditedRedJewels
    JSL $@StoreCreditedRedJewels
    PLX
    PLB
    PLX
    PLP
    CLC
    RTL
}

; The scripted inventory-full exchanges can also credit jewels directly.
awBF_spirit_guide.code_089B31! {
    LDA #$FFFC
    TSB $065A
    COP [WaitByte] ( #1D )
    COP [PrintDialogString] ( &dialogstring_089EAB )
    COP [RemoveItem] ( #01 )
    SED
    LDA $creditedRedJewels
    CLC
    ADC #$0001
    JSL $@StoreCreditedRedJewels
    CLD
    COP [GiveItem] ( #1D, &code_089B1F )
    JMP $&loc_089B10
}

wa7D_glass_opponent.code_078DBF! {
    LDA #$CFFC
    TSB $065A
    COP [WaitByte] ( #1D )
    COP [RemoveItem] ( #01 )
    SED
    LDA $creditedRedJewels
    CLC
    ADC #$0001
    JSL $@StoreCreditedRedJewels
    CLD
    COP [GiveItem] ( #18, &code_078DDC )
}

wa79_kara.code_07A5B7! {
    COP [RemoveItem] ( #01 )
    SED
    LDA $creditedRedJewels
    CLC
    ADC #$0001
    JSL $@StoreCreditedRedJewels
    CLD
  wa79_kara.loc_07A5C6!:
    COP [GiveItem] ( #16, &code_07A5CB )
}
