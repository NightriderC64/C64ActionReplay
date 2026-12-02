.filenamespace bank3
//----------------------------------------------------------------------------
// NMI handler and bank 2 call stubs
//----------------------------------------------------------------------------
// ROM $803C-$8066


// bank 2 fast SAVE (jt_save2)
call_save_turbo:
        jsr     bank_call+2             // 803C
        .word   bank2.jt_save2          // 803F -> bank 2: jt_save2
        rts                             // 8041

// NMI: RUN/STOP + RESTORE -> back to the freeze menu in bank 1,
// otherwise the normal kernal NMI
nmi_handler:
        jsr     k_udtim_kbd             // 8042
        jsr     k_stop                  // 8045
        beq     e804D                   // 8048
        jmp     k_nmi_rs232             // 804A
e804D:
        ldx     #$FB                    // 804D
        txs                             // 804F
        jsr     bank_call+1             // 8050
        .word   bank1.jt_nmi            // 8053 bank 1 $800C: freeze menu

// bank 2 SAVE
call_save:
        jsr     bank_call+2             // 8055
        .word   bank2.jt_save           // 8058 -> bank 2: jt_save
        rts                             // 805A
call_save2:
        jsr     bank_call+2             // 805B
        .word   bank2.jt_save2          // 805E -> bank 2: jt_save2
        rts                             // 8060
call_devnp:
        jsr     bank_call+2             // 8061
        .word   bank2.jt_devnp          // 8064 -> bank 2: jt_devnp
        rts                             // 8066
