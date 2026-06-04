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