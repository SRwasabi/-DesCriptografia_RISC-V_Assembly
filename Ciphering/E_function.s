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
