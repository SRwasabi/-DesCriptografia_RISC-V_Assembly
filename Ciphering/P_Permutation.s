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