.filenamespace bank0
//----------------------------------------------------------------------------
// Bank 0 jump table
//----------------------------------------------------------------------------
// Entry points called from the other banks.
// ROM $8009-$805F

e8009:
        jmp     cold_start              // 8009
e800C:
        jmp     warm_start              // 800C
e800F:
        jmp     warm_start              // 800F
e8012:
        jmp     io2_copy_read           // 8012
e8015:
        jmp     io2_copy_write          // 8015
e8018:
        jmp     l88E6                   // 8018
e801B:
        jmp     s8876                   // 801B
e801E:
        jmp     s8863                   // 801E
e8021:
        jmp     print_inline_y          // 8021
e8024:
        jmp     print_at                // 8024
e8027:
        jmp     l8821                   // 8027
e802A:
        jmp     l80C2                   // 802A
e802D:
        jmp     l888D                   // 802D
e8030:
        jmp     wait_key                // 8030
e8033:
        jsr     s8876                   // 8033
e8036:
        jmp     l888D                   // 8036
e8039:
        jsr     l888D                   // 8039
e803C:
        jmp     s8863                   // 803C
e803F:
        jmp     press_key               // 803F
e8042:
        jmp     s882B                   // 8042
e8045:
        jmp     s8816                   // 8045
e8048:
        jmp     s88BD                   // 8048
e804B:
        jmp     s881F                   // 804B
e804E:
        jmp     l8827                   // 804E
e8051:
        jmp     l8853                   // 8051
e8054:
        jmp     l885C                   // 8054
e8057:
        jmp     input_filename          // 8057
e805A:
        jmp     s9AD6                   // 805A
e805D:
        jmp     s9ADA                   // 805D
