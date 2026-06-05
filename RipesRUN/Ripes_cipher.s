.data
.globl SUB_keys
KEY_data:
    .dword 0x133457799BBCDFF1    # Chave mestre de 64 bits

SUB_keys:
    .dword 0x00001B02EFFC7072    # K1
    .dword 0x000079AED9DBC9E5    # K2
    .dword 0x000055FC8A42CF99    # K3
    .dword 0x000072ADD6DB351D    # K4
    .dword 0x00007CEC07EB53A8    # K5
    .dword 0x000063A53E507B2F    # K6
    .dword 0x0000EC84B7F618BC    # K7
    .dword 0x0000F78A3AC13BFB    # K8
    .dword 0x0000E0DBEBEDE781    # K9
    .dword 0x0000B1F347BA464F    # K10
    .dword 0x0000215FD3DED386    # K11
    .dword 0x00007571F59467E9    # K12
    .dword 0x000097C5D1FABA41    # K13
    .dword 0x00005F43B7F2E73A    # K14
    .dword 0x0000BF918D3D3F0A    # K15
    .dword 0x0000CB3D8B0E17F5    # K16


.text
.globl DES
    DES:
        call Cipher

    ret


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
        mv s10, s11
        
        call F_function
        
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
    
    
# ==========================================================
# Final Permutation (FP)
# ==========================================================
    
.text
.globl Final_Permutation

Final_Permutation:
    # Combina L|R (note: apos 16 rounds, nao fazemos swap final)
    mv   t0, a0      # t0 = R16 | L16 (64 bits concatenados)
    li   a0, 0
    srli t1, t0, 24
    andi t1, t1, 1
    slli t1, t1, 63
    or   a0, a0, t1
    srli t1, t0, 56
    andi t1, t1, 1
    slli t1, t1, 62
    or   a0, a0, t1
    srli t1, t0, 16
    andi t1, t1, 1
    slli t1, t1, 61
    or   a0, a0, t1
    srli t1, t0, 48
    andi t1, t1, 1
    slli t1, t1, 60
    or   a0, a0, t1
    srli t1, t0, 8
    andi t1, t1, 1
    slli t1, t1, 59
    or   a0, a0, t1
    srli t1, t0, 40
    andi t1, t1, 1
    slli t1, t1, 58
    or   a0, a0, t1
    srli t1, t0, 0
    andi t1, t1, 1
    slli t1, t1, 57
    or   a0, a0, t1
    srli t1, t0, 32
    andi t1, t1, 1
    slli t1, t1, 56
    or   a0, a0, t1
    srli t1, t0, 25
    andi t1, t1, 1
    slli t1, t1, 55
    or   a0, a0, t1
    srli t1, t0, 57
    andi t1, t1, 1
    slli t1, t1, 54
    or   a0, a0, t1
    srli t1, t0, 17
    andi t1, t1, 1
    slli t1, t1, 53
    or   a0, a0, t1
    srli t1, t0, 49
    andi t1, t1, 1
    slli t1, t1, 52
    or   a0, a0, t1
    srli t1, t0, 9
    andi t1, t1, 1
    slli t1, t1, 51
    or   a0, a0, t1
    srli t1, t0, 41
    andi t1, t1, 1
    slli t1, t1, 50
    or   a0, a0, t1
    srli t1, t0, 1
    andi t1, t1, 1
    slli t1, t1, 49
    or   a0, a0, t1
    srli t1, t0, 33
    andi t1, t1, 1
    slli t1, t1, 48
    or   a0, a0, t1
    srli t1, t0, 26
    andi t1, t1, 1
    slli t1, t1, 47
    or   a0, a0, t1
    srli t1, t0, 58
    andi t1, t1, 1
    slli t1, t1, 46
    or   a0, a0, t1
    srli t1, t0, 18
    andi t1, t1, 1
    slli t1, t1, 45
    or   a0, a0, t1
    srli t1, t0, 50
    andi t1, t1, 1
    slli t1, t1, 44
    or   a0, a0, t1
    srli t1, t0, 10
    andi t1, t1, 1
    slli t1, t1, 43
    or   a0, a0, t1
    srli t1, t0, 42
    andi t1, t1, 1
    slli t1, t1, 42
    or   a0, a0, t1
    srli t1, t0, 2
    andi t1, t1, 1
    slli t1, t1, 41
    or   a0, a0, t1
    srli t1, t0, 34
    andi t1, t1, 1
    slli t1, t1, 40
    or   a0, a0, t1
    srli t1, t0, 27
    andi t1, t1, 1
    slli t1, t1, 39
    or   a0, a0, t1
    srli t1, t0, 59
    andi t1, t1, 1
    slli t1, t1, 38
    or   a0, a0, t1
    srli t1, t0, 19
    andi t1, t1, 1
    slli t1, t1, 37
    or   a0, a0, t1
    srli t1, t0, 51
    andi t1, t1, 1
    slli t1, t1, 36
    or   a0, a0, t1
    srli t1, t0, 11
    andi t1, t1, 1
    slli t1, t1, 35
    or   a0, a0, t1
    srli t1, t0, 43
    andi t1, t1, 1
    slli t1, t1, 34
    or   a0, a0, t1
    srli t1, t0, 3
    andi t1, t1, 1
    slli t1, t1, 33
    or   a0, a0, t1
    srli t1, t0, 35
    andi t1, t1, 1
    slli t1, t1, 32
    or   a0, a0, t1
    srli t1, t0, 28
    andi t1, t1, 1
    slli t1, t1, 31
    or   a0, a0, t1
    srli t1, t0, 60
    andi t1, t1, 1
    slli t1, t1, 30
    or   a0, a0, t1
    srli t1, t0, 20
    andi t1, t1, 1
    slli t1, t1, 29
    or   a0, a0, t1
    srli t1, t0, 52
    andi t1, t1, 1
    slli t1, t1, 28
    or   a0, a0, t1
    srli t1, t0, 12
    andi t1, t1, 1
    slli t1, t1, 27
    or   a0, a0, t1
    srli t1, t0, 44
    andi t1, t1, 1
    slli t1, t1, 26
    or   a0, a0, t1
    srli t1, t0, 4
    andi t1, t1, 1
    slli t1, t1, 25
    or   a0, a0, t1
    srli t1, t0, 36
    andi t1, t1, 1
    slli t1, t1, 24
    or   a0, a0, t1
    srli t1, t0, 29
    andi t1, t1, 1
    slli t1, t1, 23
    or   a0, a0, t1
    srli t1, t0, 61
    andi t1, t1, 1
    slli t1, t1, 22
    or   a0, a0, t1
    srli t1, t0, 21
    andi t1, t1, 1
    slli t1, t1, 21
    or   a0, a0, t1
    srli t1, t0, 53
    andi t1, t1, 1
    slli t1, t1, 20
    or   a0, a0, t1
    srli t1, t0, 13
    andi t1, t1, 1
    slli t1, t1, 19
    or   a0, a0, t1
    srli t1, t0, 45
    andi t1, t1, 1
    slli t1, t1, 18
    or   a0, a0, t1
    srli t1, t0, 5
    andi t1, t1, 1
    slli t1, t1, 17
    or   a0, a0, t1
    srli t1, t0, 37
    andi t1, t1, 1
    slli t1, t1, 16
    or   a0, a0, t1
    srli t1, t0, 30
    andi t1, t1, 1
    slli t1, t1, 15
    or   a0, a0, t1
    srli t1, t0, 62
    andi t1, t1, 1
    slli t1, t1, 14
    or   a0, a0, t1
    srli t1, t0, 22
    andi t1, t1, 1
    slli t1, t1, 13
    or   a0, a0, t1
    srli t1, t0, 54
    andi t1, t1, 1
    slli t1, t1, 12
    or   a0, a0, t1
    srli t1, t0, 14
    andi t1, t1, 1
    slli t1, t1, 11
    or   a0, a0, t1
    srli t1, t0, 46
    andi t1, t1, 1
    slli t1, t1, 10
    or   a0, a0, t1
    srli t1, t0, 6
    andi t1, t1, 1
    slli t1, t1, 9
    or   a0, a0, t1
    srli t1, t0, 38
    andi t1, t1, 1
    slli t1, t1, 8
    or   a0, a0, t1
    srli t1, t0, 31
    andi t1, t1, 1
    slli t1, t1, 7
    or   a0, a0, t1
    srli t1, t0, 63
    andi t1, t1, 1
    slli t1, t1, 6
    or   a0, a0, t1
    srli t1, t0, 23
    andi t1, t1, 1
    slli t1, t1, 5
    or   a0, a0, t1
    srli t1, t0, 55
    andi t1, t1, 1
    slli t1, t1, 4
    or   a0, a0, t1
    srli t1, t0, 15
    andi t1, t1, 1
    slli t1, t1, 3
    or   a0, a0, t1
    srli t1, t0, 47
    andi t1, t1, 1
    slli t1, t1, 2
    or   a0, a0, t1
    srli t1, t0, 7
    andi t1, t1, 1
    slli t1, t1, 1
    or   a0, a0, t1
    srli t1, t0, 39
    andi t1, t1, 1
    or   a0, a0, t1
    
ret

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


########################################## 

P_permutation:
    li t4, 0

    # ===========================================
    # Alocando o Primeiro bit
    
    srli t3, a0, 16     # Right Shift diretamente da tabela P_box (32 - 16 = 16)
    andi t3, t3, 1      # Obtem o bit que foi selecionado, no caso de cima, o 32 - 16
    slli t3, t3, 31     # Left Shift para se encaixar em sua posição
    or t4, t4, t3       # Acumula o resultado parcial
    
    # ===========================================
    # Alocando o Segundo bit

    srli t3, a0, 25    # Right Shift diretamente da tabela P_box (32 - 7 = 25)
    andi t3, t3, 1     # Obtem o bit que foi selecionado, no caso de cima, o 32 - 7
    slli t3, t3, 30    # Left Shift para se encaixar em sua posição
    or t4, t4, t3      # Acumila o resultado parcial

    # ===========================================
    # Alocando o Terceiro bit
    
    srli t3, a0, 12
    andi t3, t3, 1
    slli t3, t3, 29
    or t4, t4, t3

    # ===========================================
    # Alocando o Quarto bit
    
    srli t3, a0, 11
    andi t3, t3, 1
    slli t3, t3, 28
    or t4, t4, t3

    # ===========================================
    # Alocando o Quinto bit

    srli t3, a0, 3
    andi t3, t3, 1
    slli t3, t3, 27
    or t4, t4, t3
    
    # ===========================================
    # Alocando o Sexto bit

    srli t3, a0, 20
    andi t3, t3, 1
    slli t3, t3, 26
    or t4, t4, t3

    srli t3, a0, 4
    andi t3, t3, 1
    slli t3, t3, 25
    or t4, t4, t3

    srli t3, a0, 15
    andi t3, t3, 1
    slli t3, t3, 24
    or t4, t4, t3

    srli t3, a0, 31
    andi t3, t3, 1
    slli t3, t3, 23
    or t4, t4, t3

    srli t3, a0, 17
    andi t3, t3, 1
    slli t3, t3, 22
    or t4, t4, t3

    srli t3, a0, 9
    andi t3, t3, 1
    slli t3, t3, 21
    or t4, t4, t3

    srli t3, a0, 6
    andi t3, t3, 1
    slli t3, t3, 20
    or t4, t4, t3

    srli t3, a0, 27
    andi t3, t3, 1
    slli t3, t3, 19
    or t4, t4, t3

    srli t3, a0, 14
    andi t3, t3, 1
    slli t3, t3, 18
    or t4, t4, t3

    srli t3, a0, 1
    andi t3, t3, 1
    slli t3, t3, 17
    or t4, t4, t3

    srli t3, a0, 22
    andi t3, t3, 1
    slli t3, t3, 16
    or t4, t4, t3

    srli t3, a0, 30
    andi t3, t3, 1
    slli t3, t3, 15
    or t4, t4, t3

    srli t3, a0, 24
    andi t3, t3, 1
    slli t3, t3, 14
    or t4, t4, t3

    srli t3, a0, 8
    andi t3, t3, 1
    slli t3, t3, 13
    or t4, t4, t3

    srli t3, a0, 18
    andi t3, t3, 1
    slli t3, t3, 12
    or t4, t4, t3

    andi t3, a0, 1
    slli t3, t3, 11
    or t4, t4, t3

    srli t3, a0, 5
    andi t3, t3, 1
    slli t3, t3, 10
    or t4, t4, t3

    srli t3, a0, 29
    andi t3, t3, 1
    slli t3, t3, 9
    or t4, t4, t3

    srli t3, a0, 23
    andi t3, t3, 1
    slli t3, t3, 8
    or t4, t4, t3

    srli t3, a0, 13
    andi t3, t3, 1
    slli t3, t3, 7
    or t4, t4, t3

    srli t3, a0, 19
    andi t3, t3, 1
    slli t3, t3, 6
    or t4, t4, t3

    srli t3, a0, 2
    andi t3, t3, 1
    slli t3, t3, 5
    or t4, t4, t3

    srli t3, a0, 26
    andi t3, t3, 1
    slli t3, t3, 4
    or t4, t4, t3

    srli t3, a0, 10
    andi t3, t3, 1
    slli t3, t3, 3
    or t4, t4, t3

    srli t3, a0, 21
    andi t3, t3, 1
    slli t3, t3, 2
    or t4, t4, t3

    srli t3, a0, 28
    andi t3, t3, 1
    slli t3, t3, 1
    or t4, t4, t3

    srli t3, a0, 7
    andi t3, t3, 1
    or t4, t4, t3

mv a0, t4        # Move o resultado parcial para o a0
ret


##########################################


.data
S_Box_1_Linear:
    .word 14, 0, 4, 15, 13, 7, 1, 4, 2, 14, 15, 2, 11, 13, 8, 1
    .word 3, 10, 10, 6, 6, 12, 12, 11, 5, 9, 9, 5, 0, 3, 7, 8
    .word 4, 15, 1, 12, 14, 8, 8, 2, 13, 4, 6, 9, 2, 1, 11, 7
    .word 15, 5, 12, 11, 9, 3, 7, 14, 3, 10, 10, 0, 5, 6, 0, 13
S_Box_2_Linear:
    .word 15, 3, 1, 13, 8, 4, 14, 7, 6, 15, 11, 2, 3, 8, 4, 14
    .word 9, 12, 7, 0, 2, 1, 13, 10, 12, 6, 0, 9, 5, 11, 10, 5
    .word 0, 13, 14, 8, 7, 10, 11, 1, 10, 3, 4, 15, 13, 4, 1, 2
    .word 5, 11, 8, 6, 12, 7, 6, 12, 9, 0, 3, 5, 2, 14, 15, 9

S_Box_3_Linear:
    .word 10, 13, 0, 7, 9, 0, 14, 9, 6, 3, 3, 4, 15, 6, 5, 10
    .word 1, 2, 13, 8, 12, 5, 7, 14, 11, 12, 4, 11, 2, 15, 8, 1
    .word 13, 1, 6, 10, 4, 13, 9, 0, 8, 6, 15, 9, 3, 8, 0, 7
    .word 11, 4, 1, 15, 2, 14, 12, 3, 5, 11, 10, 5, 14, 2, 7, 12

S_Box_4_Linear:
    .word 7, 13, 13, 8, 14, 11, 3, 5, 0, 6, 6, 15, 9, 0, 10, 3
    .word 1, 4, 2, 7, 8, 2, 5, 12, 11, 1, 12, 10, 4, 14, 15, 9
    .word 10, 3, 6, 15, 9, 0, 0, 6, 12, 10, 11, 1, 7, 13, 13, 8
    .word 15, 9, 1, 4, 3, 5, 14, 11, 5, 12, 2, 7, 8, 2, 4, 14

S_Box_5_Linear:
    .word 2, 14, 12, 11, 4, 2, 1, 12, 7, 4, 10, 7, 11, 13, 6, 1
    .word 8, 5, 5, 0, 3, 15, 15, 10, 13, 3, 0, 9, 14, 8, 9, 6
    .word 4, 11, 2, 8, 1, 12, 11, 7, 10, 1, 13, 14, 7, 2, 8, 13
    .word 15, 6, 9, 15, 12, 0, 5, 9, 6, 10, 3, 4, 0, 5, 14, 3

S_Box_6_Linear:
    .word 12, 10, 1, 15, 10, 4, 15, 2, 9, 7, 2, 12, 6, 9, 8, 5
    .word 0, 6, 13, 1, 3, 13, 4, 14, 14, 0, 7, 11, 5, 3, 11, 8
    .word 9, 4, 14, 3, 15, 2, 5, 12, 2, 9, 8, 5, 12, 15, 3, 10
    .word 7, 11, 0, 14, 4, 1, 10, 7, 1, 6, 13, 0, 11, 8, 6, 13

S_Box_7_Linear:
    .word 4, 13, 11, 0, 2, 11, 14, 7, 15, 4, 0, 9, 8, 1, 13, 10
    .word 3, 14, 12, 3, 9, 5, 7, 12, 5, 2, 10, 15, 6, 8, 1, 6
    .word 1, 6, 4, 11, 11, 13, 13, 8, 12, 1, 3, 4, 7, 10, 14, 7
    .word 10, 9, 15, 5, 6, 0, 8, 15, 0, 14, 5, 2, 9, 3, 2, 12

S_Box_8_Linear:
    .word 13, 1, 2, 15, 8, 13, 4, 8, 6, 10, 15, 3, 11, 7, 1, 4
    .word 10, 12, 9, 5, 3, 6, 14, 11, 5, 0, 0, 14, 12, 9, 7, 2
    .word 7, 2, 11, 1, 4, 14, 1, 7, 9, 4, 12, 10, 14, 8, 2, 13
    .word 0, 15, 6, 12, 10, 9, 13, 0, 15, 3, 3, 5, 5, 6, 8, 11

.text
.globl S_boxes

# Input:     a0
 #Output:    a0

S_boxes:
    la t0, S_Box_1_Linear
    li t4, 0
    srli t1, a0, 42    # Right shift para os 6 bits ficarem no começo
    andi t2, t1, 63    # mascara para pegar os 6 bits
    
    slli t2, t2, 2     # Alinhamento do indice da word
    add t0, t0, t2     # Navegando pela S_Box
    lw  t3, 0(t0)      # Pega o valor que está no t0
    
    slli t3, t3, 28    # Left Shift para ficar na frente
    or t4, t4, t3      # Deposita o temporário
    
    # ===================================
    # Segunda rodada
    
    la t0, S_Box_2_Linear
    srli t1, a0, 36    # Right shift para os 6 bits ficarem no começo
    andi t2, t1, 63    # mascara para pegar os 6 bits
    
    slli t2, t2, 2     # Alinhamento do indice da word
    add t0, t0, t2     # Navegando pela S_Box
    lw  t3, 0(t0)      # Pega o valor que está no t0
    
    slli t3, t3, 24    # Left Shift para ficar na frente
    or t4, t4, t3      # Deposita o temporário
    
    # ===================================
    # Terceira rodada
    
    la t0, S_Box_3_Linear
    srli t1, a0, 30    # Right shift para os 6 bits ficarem no começo
    andi t2, t1, 63    # mascara para pegar os 6 bits
    
    slli t2, t2, 2     # Alinhamento do indice da word
    add t0, t0, t2     # Navegando pela S_Box
    lw  t3, 0(t0)      # Pega o valor que está no t0
    
    slli t3, t3, 20    # Left Shift para ficar na frente
    or t4, t4, t3      # Deposita o temporário
    
    # ===================================
    # Quarta rodada
    
    la t0, S_Box_4_Linear
    srli t1, a0, 24    # Right shift para os 6 bits ficarem no começo
    andi t2, t1, 63    # mascara para pegar os 6 bits
    
    slli t2, t2, 2     # Alinhamento do indice da word
    add t0, t0, t2     # Navegando pela S_Box
    lw  t3, 0(t0)      # Pega o valor que está no t0
    
    slli t3, t3, 16    # Left Shift para ficar na frente
    or t4, t4, t3      # Deposita o temporário
    
    # ===================================
    # Quinta rodada
    
    la t0, S_Box_5_Linear
    srli t1, a0, 18    # Right shift para os 6 bits ficarem no começo
    andi t2, t1, 63    # mascara para pegar os 6 bits
    
    slli t2, t2, 2     # Alinhamento do indice da word
    add t0, t0, t2     # Navegando pela S_Box
    lw  t3, 0(t0)      # Pega o valor que está no t0
    
    slli t3, t3, 12    # Left Shift para ficar na frente
    or t4, t4, t3      # Deposita o temporário
    
    # ===================================
    # Sexta rodada
    
    la t0, S_Box_6_Linear
    srli t1, a0, 12    # Right shift para os 6 bits ficarem no começo
    andi t2, t1, 63    # mascara para pegar os 6 bits
    
    slli t2, t2, 2     # Alinhamento do indice da word
    add t0, t0, t2     # Navegando pela S_Box
    lw  t3, 0(t0)      # Pega o valor que está no t0
    
    slli t3, t3, 8    # Left Shift para ficar na frente
    or t4, t4, t3      # Deposita o temporário
    
    # ===================================
    # Setima rodada
    
    la t0, S_Box_7_Linear
    srli t1, a0, 6    # Right shift para os 6 bits ficarem no começo
    andi t2, t1, 63    # mascara para pegar os 6 bits
    
    slli t2, t2, 2     # Alinhamento do indice da word
    add t0, t0, t2     # Navegando pela S_Box
    lw  t3, 0(t0)      # Pega o valor que está no t0
    
    slli t3, t3, 4   # Left Shift para ficar na frente
    or t4, t4, t3      # Deposita o temporário
    
    # ===================================
    # Oitava rodada
    
    la t0, S_Box_8_Linear
    andi t2, a0, 63    # mascara para pegar os 6 bits
    
    slli t2, t2, 2     # Alinhamento do indice da word
    add t0, t0, t2     # Navegando pela S_Box
    lw  t3, 0(t0)      # Pega o valor que está no t0
    
    or t4, t4, t3      # Deposita o temporário
    
mv a0, t4              # a0 <- t4
ret                    # Retorna

  
  
  
##########################################

#                            Tabela E
#    ===============================================================
#                 32     1    2     3     4    5
#                  4     5    6     7     8    9
#                  8     9   10    11    12   13
#                 12    13   14    15    16   17
#                 16    17   18    19    20   21
#                 20    21   22    23    24   25
#                 24    25   26    27    28   29
#                 28    29   30    31    32    1
    
.text
.globl E_expansion

E_expansion:
    li t4, 0          # Resultado parcial
    
    # ===================================
    # Primeiro bit

    andi t3, a0, 1    # pega o bit 32 (segundo a tabela)
    slli t3, t3, 47   # Left Shitf para alocar ele na posição 47
    or t4, t4, t3     # Acumula o resultado parcial
    
    # ===================================
    # Segundo bit

    srli t3, a0, 31   # pega o bit 1 (segundo a tabela)
    andi t3, t3, 1    # pega o bit selecionado
    slli t3, t3, 46   # Left Shift para alocar ele na posição 46
    or t4, t4, t3     # Acumula o resultado parcial
    
    # ===================================
    # Terceiro bit

    srli t3, a0, 30
    andi t3, t3, 1
    slli t3, t3, 45
    or t4, t4, t3
    
    # ===================================
    # Quarto bit

    srli t3, a0, 29
    andi t3, t3, 1
    slli t3, t3, 44
    or t4, t4, t3

    srli t3, a0, 28
    andi t3, t3, 1
    slli t3, t3, 43
    or t4, t4, t3

    srli t3, a0, 27
    andi t3, t3, 1
    slli t3, t3, 42
    or t4, t4, t3

    srli t3, a0, 28
    andi t3, t3, 1
    slli t3, t3, 41
    or t4, t4, t3

    srli t3, a0, 27
    andi t3, t3, 1
    slli t3, t3, 40
    or t4, t4, t3

    srli t3, a0, 26
    andi t3, t3, 1
    slli t3, t3, 39
    or t4, t4, t3

    srli t3, a0, 25
    andi t3, t3, 1
    slli t3, t3, 38
    or t4, t4, t3

    srli t3, a0, 24
    andi t3, t3, 1
    slli t3, t3, 37
    or t4, t4, t3

    srli t3, a0, 23
    andi t3, t3, 1
    slli t3, t3, 36
    or t4, t4, t3

    srli t3, a0, 24
    andi t3, t3, 1
    slli t3, t3, 35
    or t4, t4, t3

    srli t3, a0, 23
    andi t3, t3, 1
    slli t3, t3, 34
    or t4, t4, t3

    srli t3, a0, 22
    andi t3, t3, 1
    slli t3, t3, 33
    or t4, t4, t3

    srli t3, a0, 21
    andi t3, t3, 1
    slli t3, t3, 32
    or t4, t4, t3

    srli t3, a0, 20
    andi t3, t3, 1
    slli t3, t3, 31
    or t4, t4, t3

    srli t3, a0, 19
    andi t3, t3, 1
    slli t3, t3, 30
    or t4, t4, t3

    srli t3, a0, 20
    andi t3, t3, 1
    slli t3, t3, 29
    or t4, t4, t3

    srli t3, a0, 19
    andi t3, t3, 1
    slli t3, t3, 28
    or t4, t4, t3

    srli t3, a0, 18
    andi t3, t3, 1
    slli t3, t3, 27
    or t4, t4, t3

    srli t3, a0, 17
    andi t3, t3, 1
    slli t3, t3, 26
    or t4, t4, t3

    srli t3, a0, 16
    andi t3, t3, 1
    slli t3, t3, 25
    or t4, t4, t3

    srli t3, a0, 15
    andi t3, t3, 1
    slli t3, t3, 24
    or t4, t4, t3

    srli t3, a0, 16
    andi t3, t3, 1
    slli t3, t3, 23
    or t4, t4, t3

    srli t3, a0, 15
    andi t3, t3, 1
    slli t3, t3, 22
    or t4, t4, t3

    srli t3, a0, 14
    andi t3, t3, 1
    slli t3, t3, 21
    or t4, t4, t3

    srli t3, a0, 13
    andi t3, t3, 1
    slli t3, t3, 20
    or t4, t4, t3

    srli t3, a0, 12
    andi t3, t3, 1
    slli t3, t3, 19
    or t4, t4, t3

    srli t3, a0, 11
    andi t3, t3, 1
    slli t3, t3, 18
    or t4, t4, t3

    srli t3, a0, 12
    andi t3, t3, 1
    slli t3, t3, 17
    or t4, t4, t3

    srli t3, a0, 11
    andi t3, t3, 1
    slli t3, t3, 16
    or t4, t4, t3

    srli t3, a0, 10
    andi t3, t3, 1
    slli t3, t3, 15
    or t4, t4, t3

    srli t3, a0, 9
    andi t3, t3, 1
    slli t3, t3, 14
    or t4, t4, t3

    srli t3, a0, 8
    andi t3, t3, 1
    slli t3, t3, 13
    or t4, t4, t3

    srli t3, a0, 7
    andi t3, t3, 1
    slli t3, t3, 12
    or t4, t4, t3

    srli t3, a0, 8
    andi t3, t3, 1
    slli t3, t3, 11
    or t4, t4, t3

    srli t3, a0, 7
    andi t3, t3, 1
    slli t3, t3, 10
    or t4, t4, t3

    srli t3, a0, 6
    andi t3, t3, 1
    slli t3, t3, 9
    or t4, t4, t3

    srli t3, a0, 5
    andi t3, t3, 1
    slli t3, t3, 8
    or t4, t4, t3

    srli t3, a0, 4
    andi t3, t3, 1
    slli t3, t3, 7
    or t4, t4, t3

    srli t3, a0, 3
    andi t3, t3, 1
    slli t3, t3, 6
    or t4, t4, t3

    srli t3, a0, 4
    andi t3, t3, 1
    slli t3, t3, 5
    or t4, t4, t3

    srli t3, a0, 3
    andi t3, t3, 1
    slli t3, t3, 4
    or t4, t4, t3

    srli t3, a0, 2
    andi t3, t3, 1
    slli t3, t3, 3
    or t4, t4, t3

    srli t3, a0, 1
    andi t3, t3, 1
    slli t3, t3, 2
    or t4, t4, t3

    andi t3, a0, 1
    slli t3, t3, 1
    or t4, t4, t3
    
    # ===================================
    # Ultimo bit

    srli t3, a0, 31
    andi t3, t3, 1
    or t4, t4, t3

mv a0, t4            # Move o resultado parcial para o t4
ret                  # Retorna a função

########################################## 

#          Permutação Inicial            #

########################################## 

#                   Tabela IP
#        ===============================
#            58 50 42 34 26 18 10 2
#            60 52 44 36 28 20 12 4
#            62 54 46 38 30 22 14 6
#            64 56 48 40 32 24 16 8
#            57 49 41 33 25 17 9 1
#            59 51 43 35 27 19 11 3
#            61 53 45 37 29 21 13 5
#            63 55 47 39 31 23 15 7


.text
.globl Initial_permutation

Initial_permutation:
    li t4, 0
    # ===========================================
    # Alocando o Primeiro bit
    
    srli t0, a0, 6    # Right Shift para o bit 58 (64-58)
    andi t0, t0, 1    # pega o bit que foi deslocado
    slli t0, t0, 63   # Left Shift para alocar na primeira posição
    or t4, t4, t0     # Acumula o resultado parcial
    
    # ===========================================
    # Alocando o Segundo bit
    
    srli t0, a0, 14   # Right Shift para o bit 50 (64 - 50)
    andi t0, t0, 1    # pega o bit que foi deslocado
    slli t0, t0, 62   # Left Shift para alocar na segunda posição
    or t4, t4, t0     # Acumula o resultado parcial

    srli t0, a0, 22
    andi t0, t0, 1
    slli t0, t0, 61
    or t4, t4, t0

    srli t0, a0, 30
    andi t0, t0, 1
    slli t0, t0, 60
    or t4, t4, t0

    srli t0, a0, 38
    andi t0, t0, 1
    slli t0, t0, 59
    or t4, t4, t0

    srli t0, a0, 46
    andi t0, t0, 1
    slli t0, t0, 58
    or t4, t4, t0

    srli t0, a0, 54
    andi t0, t0, 1
    slli t0, t0, 57
    or t4, t4, t0

    srli t0, a0, 62
    andi t0, t0, 1
    slli t0, t0, 56
    or t4, t4, t0

    srli t0, a0, 4
    andi t0, t0, 1
    slli t0, t0, 55
    or t4, t4, t0

    srli t0, a0, 12
    andi t0, t0, 1
    slli t0, t0, 54
    or t4, t4, t0

    srli t0, a0, 20
    andi t0, t0, 1
    slli t0, t0, 53
    or t4, t4, t0

    srli t0, a0, 28
    andi t0, t0, 1
    slli t0, t0, 52
    or t4, t4, t0

    srli t0, a0, 36
    andi t0, t0, 1
    slli t0, t0, 51
    or t4, t4, t0

    srli t0, a0, 44
    andi t0, t0, 1
    slli t0, t0, 50
    or t4, t4, t0

    srli t0, a0, 52
    andi t0, t0, 1
    slli t0, t0, 49
    or t4, t4, t0

    srli t0, a0, 60
    andi t0, t0, 1
    slli t0, t0, 48
    or t4, t4, t0

    srli t0, a0, 2
    andi t0, t0, 1
    slli t0, t0, 47
    or t4, t4, t0

    srli t0, a0, 10
    andi t0, t0, 1
    slli t0, t0, 46
    or t4, t4, t0

    srli t0, a0, 18
    andi t0, t0, 1
    slli t0, t0, 45
    or t4, t4, t0

    srli t0, a0, 26
    andi t0, t0, 1
    slli t0, t0, 44
    or t4, t4, t0

    srli t0, a0, 34
    andi t0, t0, 1
    slli t0, t0, 43
    or t4, t4, t0

    srli t0, a0, 42
    andi t0, t0, 1
    slli t0, t0, 42
    or t4, t4, t0

    srli t0, a0, 50
    andi t0, t0, 1
    slli t0, t0, 41
    or t4, t4, t0

    srli t0, a0, 58
    andi t0, t0, 1
    slli t0, t0, 40
    or t4, t4, t0

    andi t0, a0, 1
    slli t0, t0, 39
    or t4, t4, t0

    srli t0, a0, 8
    andi t0, t0, 1
    slli t0, t0, 38
    or t4, t4, t0

    srli t0, a0, 16
    andi t0, t0, 1
    slli t0, t0, 37
    or t4, t4, t0

    srli t0, a0, 24
    andi t0, t0, 1
    slli t0, t0, 36
    or t4, t4, t0

    srli t0, a0, 32
    andi t0, t0, 1
    slli t0, t0, 35
    or t4, t4, t0

    srli t0, a0, 40
    andi t0, t0, 1
    slli t0, t0, 34
    or t4, t4, t0

    srli t0, a0, 48
    andi t0, t0, 1
    slli t0, t0, 33
    or t4, t4, t0

    srli t0, a0, 56
    andi t0, t0, 1
    slli t0, t0, 32
    or t4, t4, t0

    srli t0, a0, 7
    andi t0, t0, 1
    slli t0, t0, 31
    or t4, t4, t0

    srli t0, a0, 15
    andi t0, t0, 1
    slli t0, t0, 30
    or t4, t4, t0

    srli t0, a0, 23
    andi t0, t0, 1
    slli t0, t0, 29
    or t4, t4, t0

    srli t0, a0, 31
    andi t0, t0, 1
    slli t0, t0, 28
    or t4, t4, t0

    srli t0, a0, 39
    andi t0, t0, 1
    slli t0, t0, 27
    or t4, t4, t0

    srli t0, a0, 47
    andi t0, t0, 1
    slli t0, t0, 26
    or t4, t4, t0

    srli t0, a0, 55
    andi t0, t0, 1
    slli t0, t0, 25
    or t4, t4, t0

    srli t0, a0, 63
    andi t0, t0, 1
    slli t0, t0, 24
    or t4, t4, t0

    srli t0, a0, 5
    andi t0, t0, 1
    slli t0, t0, 23
    or t4, t4, t0

    srli t0, a0, 13
    andi t0, t0, 1
    slli t0, t0, 22
    or t4, t4, t0

    srli t0, a0, 21
    andi t0, t0, 1
    slli t0, t0, 21
    or t4, t4, t0

    srli t0, a0, 29
    andi t0, t0, 1
    slli t0, t0, 20
    or t4, t4, t0

    srli t0, a0, 37
    andi t0, t0, 1
    slli t0, t0, 19
    or t4, t4, t0

    srli t0, a0, 45
    andi t0, t0, 1
    slli t0, t0, 18
    or t4, t4, t0

    srli t0, a0, 53
    andi t0, t0, 1
    slli t0, t0, 17
    or t4, t4, t0

    srli t0, a0, 61
    andi t0, t0, 1
    slli t0, t0, 16
    or t4, t4, t0

    srli t0, a0, 3
    andi t0, t0, 1
    slli t0, t0, 15
    or t4, t4, t0

    srli t0, a0, 11
    andi t0, t0, 1
    slli t0, t0, 14
    or t4, t4, t0

    srli t0, a0, 19
    andi t0, t0, 1
    slli t0, t0, 13
    or t4, t4, t0

    srli t0, a0, 27
    andi t0, t0, 1
    slli t0, t0, 12
    or t4, t4, t0

    srli t0, a0, 35
    andi t0, t0, 1
    slli t0, t0, 11
    or t4, t4, t0

    srli t0, a0, 43
    andi t0, t0, 1
    slli t0, t0, 10
    or t4, t4, t0

    srli t0, a0, 51
    andi t0, t0, 1
    slli t0, t0, 9
    or t4, t4, t0

    srli t0, a0, 59
    andi t0, t0, 1
    slli t0, t0, 8
    or t4, t4, t0

    srli t0, a0, 1
    andi t0, t0, 1
    slli t0, t0, 7
    or t4, t4, t0

    srli t0, a0, 9
    andi t0, t0, 1
    slli t0, t0, 6
    or t4, t4, t0

    srli t0, a0, 17
    andi t0, t0, 1
    slli t0, t0, 5
    or t4, t4, t0

    srli t0, a0, 25
    andi t0, t0, 1
    slli t0, t0, 4
    or t4, t4, t0

    srli t0, a0, 33
    andi t0, t0, 1
    slli t0, t0, 3
    or t4, t4, t0

    srli t0, a0, 41
    andi t0, t0, 1
    slli t0, t0, 2
    or t4, t4, t0

    srli t0, a0, 49
    andi t0, t0, 1
    slli t0, t0, 1
    or t4, t4, t0
    
    # ===========================================
    # Alocando o Último bit

    srli t0, a0, 57
    andi t0, t0, 1
    or t4, t4, t0

    mv a0, t4         # Move o resultado parcial para o a0
ret
    
