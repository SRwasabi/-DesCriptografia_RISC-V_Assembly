########################################## 

#               Função F                 #

########################################## 

.text
.globl F_function

# Inputs: a0(Rn-1) / a1(Kn) / a2(Ln-1)
# Output: a0

F_function:
    addi sp, sp, -24     # Aumenta a stack em 16
    sd ra, 16(sp)        # Salva a Stack
    sd a1, 8(sp)         # Salva Kn
    sd a2, 0(sp)         # Salva Ln - 1
    
    call E_expansion     # chama função E_expansion
    
    ld a1, 8(sp)
    xor a0, a0, a1       # Xor de Rn-1 e Kn
    
    call S_boxes 
    call P_permutation

    ld a2, 0(sp)
    xor a0, a0, a2
    
    ld ra, 16(sp)        # Voltando para a Stack
    addi sp, sp, 24      # Libera espaço 
    
ret