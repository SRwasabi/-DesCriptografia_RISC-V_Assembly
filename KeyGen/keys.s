  
#    ========================================================
#                              PC-1
#
#              57   49    41   33    25    17    9
#               1   58    50   42    34    26   18
#              10    2    59   51    43    35   27
#              19   11     3   60    52    44   36
#              63   55    47   39    31    23   15
#               7   62    54   46    38    30   22
#              14    6    61   53    45    37   29
#              21   13     5   28    20    12    4
#
#    ========================================================
.data
KEY_data:
    .dword 0x133457799BBCDFF1
    #chave
    
SUB_keys:
    
    
.text
.globl Keys

Keys:
    la t0, KEY_data        # Aponta para o endereço da chave
    ld t6, 0(t0)           # Carrega a chave de 64 bits para t6
    li t4, 0               # Zera o acumulador
    
    # ===========================================
    # Gerando nova chave de 56bits
    # ===========================================
    
    # ===========================================
    # Primeiro bit da chave

    srli t5, t6, 7         # Right Shift diretamente da tabela PC-1 (64-57)
    andi t5, t5, 1         # obtem o bit que foi selecionado (64-57)
    slli t5, t5, 55        # Left shift para se encaixar na primeira posição 
    or t4, t4, t5          # Acumula o resultado parcial 
    
    # ===========================================
    # Segundo bit da chave

    srli t5, t6, 15        # Right Shift diretamente da tabela PC-1 (64-49) 
    andi t5, t5, 1         # obtem o bit que foi selecionado (64-49) 
    slli t5, t5, 54        # Left shift para se encaixar na primeira posição 
    or t4, t4, t5          # Acumula o resultado parcial 
    
    # ===========================================
    # Terceiro bit da chave

    srli t5, t6, 23        # Right Shift diretamente da tabela PC-1 (64-41) 
    andi t5, t5, 1         # obtem o bit que foi selecionado (64-41) 
    slli t5, t5, 53        # Left shift para se encaixar na primeira posição 
    or t4, t4, t5          # Acumula o resultado parcial 

    srli t5, t6, 31
    andi t5, t5, 1
    slli t5, t5, 52
    or t4, t4, t5

    srli t5, t6, 39
    andi t5, t5, 1
    slli t5, t5, 51
    or t4, t4, t5

    srli t5, t6, 47
    andi t5, t5, 1
    slli t5, t5, 50
    or t4, t4, t5

    srli t5, t6, 55
    andi t5, t5, 1
    slli t5, t5, 49
    or t4, t4, t5

    srli t5, t6, 63
    andi t5, t5, 1
    slli t5, t5, 48
    or t4, t4, t5

    srli t5, t6, 6
    andi t5, t5, 1
    slli t5, t5, 47
    or t4, t4, t5

    srli t5, t6, 14
    andi t5, t5, 1
    slli t5, t5, 46
    or t4, t4, t5

    srli t5, t6, 22
    andi t5, t5, 1
    slli t5, t5, 45
    or t4, t4, t5

    srli t5, t6, 30
    andi t5, t5, 1
    slli t5, t5, 44
    or t4, t4, t5

    srli t5, t6, 38
    andi t5, t5, 1
    slli t5, t5, 43
    or t4, t4, t5

    srli t5, t6, 46
    andi t5, t5, 1
    slli t5, t5, 42
    or t4, t4, t5

    srli t5, t6, 54
    andi t5, t5, 1
    slli t5, t5, 41
    or t4, t4, t5

    srli t5, t6, 62
    andi t5, t5, 1
    slli t5, t5, 40
    or t4, t4, t5

    srli t5, t6, 5
    andi t5, t5, 1
    slli t5, t5, 39
    or t4, t4, t5

    srli t5, t6, 13
    andi t5, t5, 1
    slli t5, t5, 38
    or t4, t4, t5

    srli t5, t6, 21
    andi t5, t5, 1
    slli t5, t5, 37
    or t4, t4, t5

    srli t5, t6, 29
    andi t5, t5, 1
    slli t5, t5, 36
    or t4, t4, t5

    srli t5, t6, 37
    andi t5, t5, 1
    slli t5, t5, 35
    or t4, t4, t5

    srli t5, t6, 45
    andi t5, t5, 1
    slli t5, t5, 34
    or t4, t4, t5

    srli t5, t6, 53
    andi t5, t5, 1
    slli t5, t5, 33
    or t4, t4, t5

    srli t5, t6, 61
    andi t5, t5, 1
    slli t5, t5, 32
    or t4, t4, t5

    srli t5, t6, 4
    andi t5, t5, 1
    slli t5, t5, 31
    or t4, t4, t5

    srli t5, t6, 12
    andi t5, t5, 1
    slli t5, t5, 30
    or t4, t4, t5

    srli t5, t6, 20
    andi t5, t5, 1
    slli t5, t5, 29
    or t4, t4, t5

    srli t5, t6, 28
    andi t5, t5, 1
    slli t5, t5, 28
    or t4, t4, t5

    srli t5, t6, 1
    andi t5, t5, 1
    slli t5, t5, 27
    or t4, t4, t5

    srli t5, t6, 9
    andi t5, t5, 1
    slli t5, t5, 26
    or t4, t4, t5

    srli t5, t6, 17
    andi t5, t5, 1
    slli t5, t5, 25
    or t4, t4, t5

    srli t5, t6, 25
    andi t5, t5, 1
    slli t5, t5, 24
    or t4, t4, t5

    srli t5, t6, 33
    andi t5, t5, 1
    slli t5, t5, 23
    or t4, t4, t5

    srli t5, t6, 41
    andi t5, t5, 1
    slli t5, t5, 22
    or t4, t4, t5

    srli t5, t6, 49
    andi t5, t5, 1
    slli t5, t5, 21
    or t4, t4, t5

    srli t5, t6, 57
    andi t5, t5, 1
    slli t5, t5, 20
    or t4, t4, t5

    srli t5, t6, 2
    andi t5, t5, 1
    slli t5, t5, 19
    or t4, t4, t5

    srli t5, t6, 10
    andi t5, t5, 1
    slli t5, t5, 18
    or t4, t4, t5

    srli t5, t6, 18
    andi t5, t5, 1
    slli t5, t5, 17
    or t4, t4, t5

    srli t5, t6, 26
    andi t5, t5, 1
    slli t5, t5, 16
    or t4, t4, t5

    srli t5, t6, 34
    andi t5, t5, 1
    slli t5, t5, 15
    or t4, t4, t5

    srli t5, t6, 42
    andi t5, t5, 1
    slli t5, t5, 14
    or t4, t4, t5

    srli t5, t6, 50
    andi t5, t5, 1
    slli t5, t5, 13
    or t4, t4, t5

    srli t5, t6, 58
    andi t5, t5, 1
    slli t5, t5, 12
    or t4, t4, t5

    srli t5, t6, 3
    andi t5, t5, 1
    slli t5, t5, 11
    or t4, t4, t5

    srli t5, t6, 11
    andi t5, t5, 1
    slli t5, t5, 10
    or t4, t4, t5

    srli t5, t6, 19
    andi t5, t5, 1
    slli t5, t5, 9
    or t4, t4, t5

    srli t5, t6, 27
    andi t5, t5, 1
    slli t5, t5, 8
    or t4, t4, t5

    srli t5, t6, 35
    andi t5, t5, 1
    slli t5, t5, 7
    or t4, t4, t5

    srli t5, t6, 43
    andi t5, t5, 1
    slli t5, t5, 6
    or t4, t4, t5

    srli t5, t6, 51
    andi t5, t5, 1
    slli t5, t5, 5
    or t4, t4, t5

    srli t5, t6, 59
    andi t5, t5, 1
    slli t5, t5, 4
    or t4, t4, t5

    srli t5, t6, 36
    andi t5, t5, 1
    slli t5, t5, 3
    or t4, t4, t5

    srli t5, t6, 44
    andi t5, t5, 1
    slli t5, t5, 2
    or t4, t4, t5

    srli t5, t6, 52
    andi t5, t5, 1
    slli t5, t5, 1
    or t4, t4, t5

    # ===========================================
    # Ultimo bit da chave

    srli t5, t6, 60
    andi t5, t5, 1
    or t4, t4, t5

    # ===========================================
    
    mv t6, t4                # Se torna a nova chave
    
    
#    ========================================================
#                     Iteration     Number of
#                      Number      Left Shifts
#
#                          1          1
#                          2          1
#                          3          2
#                          4          2
#                          5          2
#                          6          2
#                          7          2
#                          8          2
#                          9          1
#                         10          2
#                         11          2
#                         12          2
#                         13          2
#                         14          2
#                         15          2
#                         16          1
#    ========================================================


#    ========================================================
#                              PC-2
#
#                 14    17   11    24     1    5
#                  3    28   15     6    21   10
#                 23    19   12     4    26    8
#                 16     7   27    20    13    2
#                 41    52   31    37    47   55
#                 30    40   51    45    33   48
#                 44    49   39    56    34   53
#                 46    42   50    36    29   32
#    
#    ========================================================

    
    # ===========================================
    # Gerando subchaves de 56bits e permutando elas
    # ===========================================
    
    la t5, SUB_keys            # Ponteiro para salvar as sub-chaves
    srli t4, t6, 28            # Mascara para obter o lado esquerdo
    
    li t2, 0xFFFFFFF           # Mascara de 28 bits
    and t3, t6, t2             # Mascara para obter o lado direito
    
    # ===========================================
    # Primeira construção de subchave
    
    # Formando a sub-chave
    
    slli t2, t4, 1             # Left Shift da tabela
    srli t1, t4, 27            # Torna o Shift Circular
    or t1, t1, t2              # Novo lado esquerdo de L1
    
    slli t2, t3, 1             # Left Shift da tabela
    srli t0, t3, 27            # Torna o Shift Circular
    or t0, t0, t2              # Novo lado direito de R1
    
    slli t1, t1, 28            # Left Shift para posicionar o lado esquerdo
    or t1, t1, t0              # Sub Chave inteira Shiftada
    
    # Permutando a sub-chave
    
        # ===========================================
        # Primeira Permutação da subchave
        
        srli t4, t1, 42            # Right Shift para o bit 14 (56 - 14)
        andi t4, t4, 1             # Obtem o bit que foi deslocado
        slli t4, t4, 47            # Desloca ele para a posição correspondente
        or t2, t4, t2              # Acumula a chave parcial
        
        # ===========================================
        # Segunda Permutação da subchave
        
        srli t4, t1, 39            # Right Shift para o bit 17 (56 - 17)
        addi t4, t4, 1             # Obtem o bit que foi deslocado
        slli t4, t4, 46            # Desloca ele para a posição correspondente
        or t2, t4, t2              # Acumula a chave parcial
        
    
    
        sd t1, 0(t5)               # Salva na memória
    
    # ===========================================
    # Segunda construção de subchave
        
    slli t2, t4, 2
    srli t1, t4, 26
    or t1, t1, t2
    
    slli t2, t3, 2
    srli t0, t3, 26
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 8(t5)
    
    # ===========================================
    # Terceira construção de subchave
        
    slli t2, t4, 4
    srli t1, t4, 24
    or t1, t1, t2
    
    slli t2, t3, 4
    srli t0, t3, 24
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 16(t5)

    # ===========================================
    # Quarta construção de subchave
        
    slli t2, t4, 6
    srli t1, t4, 22
    or t1, t1, t2
    
    slli t2, t3, 6
    srli t0, t3, 22
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 24(t5)

    # ===========================================
    # Quinta construção de subchave
        
    slli t2, t4, 8
    srli t1, t4, 20
    or t1, t1, t2
    
    slli t2, t3, 8
    srli t0, t3, 20
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 32(t5)

    # ===========================================
    # Sexta construção de subchave
        
    slli t2, t4, 10
    srli t1, t4, 18
    or t1, t1, t2
    
    slli t2, t3, 10
    srli t0, t3, 18
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 40(t5)

    # ===========================================
    # Setima construção de subchave
        
    slli t2, t4, 12
    srli t1, t4, 16
    or t1, t1, t2
    
    slli t2, t3, 12
    srli t0, t3, 16
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 48(t5)

    # ===========================================
    # Oitava construção de subchave
        
    slli t2, t4, 14
    srli t1, t4, 14
    or t1, t1, t2
    
    slli t2, t3, 14
    srli t0, t3, 14
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 56(t5)

    # ===========================================
    # Nona construção de subchave
        
    slli t2, t4, 15
    srli t1, t4, 13
    or t1, t1, t2
    
    slli t2, t3, 15
    srli t0, t3, 13
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 64(t5)

    # ===========================================
    # Decima construção de subchave
        
    slli t2, t4, 17
    srli t1, t4, 11
    or t1, t1, t2
    
    slli t2, t3, 17
    srli t0, t3, 11
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 72(t5)

    # ===========================================
    # Decima primeira construção de subchave
        
    slli t2, t4, 19
    srli t1, t4, 9
    or t1, t1, t2
    
    slli t2, t3, 19
    srli t0, t3, 9
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 80(t5)

    # ===========================================
    # Decima segunda construção de subchave
        
    slli t2, t4, 21
    srli t1, t4, 7
    or t1, t1, t2
    
    slli t2, t3, 21
    srli t0, t3, 7
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 88(t5)

    # ===========================================
    # Decima terceira construção de subchave
        
    slli t2, t4, 23
    srli t1, t4, 5
    or t1, t1, t2
    
    slli t2, t3, 23
    srli t0, t3, 5
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 96(t5)

    # ===========================================
    # Decima quarta construção de subchave
        
    slli t2, t4, 25
    srli t1, t4, 3
    or t1, t1, t2
    
    slli t2, t3, 25
    srli t0, t3, 3
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 104(t5)

    # ===========================================
    # Decima quinta construção de subchave
        
    slli t2, t4, 27
    srli t1, t4, 1
    or t1, t1, t2
    
    slli t2, t3, 27
    srli t0, t3, 1
    or t0, t0, t2
    
    slli t1, t1, 28
    or t1, t1, t0
    
    sd t1, 112(t5)

    # ===========================================
    # Decima sexta construção de subchave
        
    # Na ultima iteração o shift cumulativo alcança 28 bits,
    # resultando nos blocos originais intactos.
    slli t1, t4, 28
    or t1, t1, t3
    
    sd t1, 120(t5)
    


