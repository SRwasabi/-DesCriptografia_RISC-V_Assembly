
.text
.globl Cipher

# Inputs: a0 (word 64bits) // Keys x16
# Output: a0

Cipher:
    addi sp, sp, -48
    sd ra, 40(sp)
    sd s9, 32(sp)
    sd s10, 24(sp)
    sd s11, 16(sp)
    sd s2, 8(sp)
    sd s3, 0(sp)
    
    li s2, 0
    li s3, 16
    la s9, SUB_keys
    li a0, 0x123456789ABCDEF
    
    call Initial_permutation
    
    srli s10, a0, 32
    
    slli s11, a0, 32
    srli s11, s11, 32
    
    Loop_f:
        ld a1, 0(s9)
        mv a2, s10
        mv a0, s11
        
        call F_function
        
        mv s10, s11
        mv s11, a0
        
        addi s2, s2, 1
        addi s9, s9, 8
        blt s2, s3, Loop_f

    slli a0, s11, 32
    slli s10, s10, 32
    srli s10, s10, 32
    or a0, a0, s10
    
    call Final_Permutation
    
    mv s4, a0
    
    ld ra, 40(sp)
    ld s9, 32(sp)
    ld s10, 24(sp)
    ld s11, 16(sp)
    ld s2, 8(sp)
    ld s3, 0(sp)
    addi sp, sp, 48
    
ret
    
    



    
