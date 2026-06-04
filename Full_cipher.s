# ============================================================
# DES Cipher Completo - RISC-V RV64I
# 16 rounds Feistel totalmente desenrolados
# Function F inline (E + XOR + S-boxes + P)
# Chaves carregadas da memoria SUB_keys
# Zero loops, zero branches nos rounds
# ============================================================

# ============================================================
# Triple DES Key Schedule - RISC-V RV64I
# Totalmente desenrolado, sem loops, sem branches
# Shifts circulares usando APENAS imediatos (shamt)
# ============================================================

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
INPUT:
    .dword 0x123456789ABCDEF

KEY_data:
    .dword 0x133457799BBCDFF1    # Chave mestre de 64 bits

SUB_keys:
    .zero 128                 # 16 subchaves de 64 bits
    
S_Box_1_Linear:
    .word 14, 4, 13, 1, 2, 15, 11, 8, 3, 10, 6, 12, 5, 9, 0, 7
    .word 0, 15, 7, 4, 14, 2, 13, 1, 10, 6, 12, 11, 9, 5, 3, 8
    .word 4, 1, 14, 8, 13, 6, 2, 11, 15, 12, 9, 7, 3, 10, 5, 0
    .word 15, 12, 8, 2, 4, 9, 1, 7, 5, 11, 3, 14, 10, 0, 6, 13
S_Box_2_Linear:
    .word 15, 1, 8, 14, 6, 11, 3, 4, 9, 7, 2, 13, 12, 0, 5, 10
    .word 3, 13, 4, 7, 15, 2, 8, 14, 12, 0, 1, 10, 6, 9, 11, 5
    .word 0, 14, 7, 11, 10, 4, 13, 1, 5, 8, 12, 6, 9, 3, 2, 15
    .word 13, 8, 10, 1, 3, 15, 4, 2, 11, 6, 7, 12, 0, 5, 14, 9
S_Box_3_Linear:
    .word 10, 0, 9, 14, 6, 3, 15, 5, 1, 13, 12, 7, 11, 4, 2, 8
    .word 13, 7, 0, 9, 3, 4, 6, 10, 2, 8, 5, 14, 12, 11, 15, 1
    .word 13, 6, 4, 9, 8, 15, 3, 0, 11, 1, 2, 12, 5, 10, 14, 7
    .word 1, 10, 13, 0, 6, 9, 8, 7, 4, 15, 14, 3, 11, 5, 2, 12
S_Box_4_Linear:
    .word 7, 13, 14, 3, 0, 6, 9, 10, 1, 2, 8, 5, 11, 12, 4, 15
    .word 13, 8, 11, 5, 6, 15, 0, 3, 4, 7, 2, 12, 1, 10, 14, 9
    .word 10, 6, 9, 0, 12, 11, 7, 13, 15, 1, 3, 14, 5, 2, 8, 4
    .word 3, 15, 0, 6, 10, 1, 13, 8, 9, 4, 5, 11, 12, 7, 2, 14
S_Box_5_Linear:
    .word 2, 12, 4, 1, 7, 10, 11, 6, 8, 5, 3, 15, 13, 0, 14, 9
    .word 14, 11, 2, 12, 4, 7, 13, 1, 5, 0, 15, 10, 3, 9, 8, 6
    .word 4, 2, 1, 11, 10, 13, 7, 8, 15, 9, 12, 5, 6, 3, 0, 14
    .word 11, 8, 12, 7, 1, 14, 2, 13, 6, 15, 0, 9, 10, 4, 5, 3
S_Box_6_Linear:
    .word 12, 1, 10, 15, 9, 2, 6, 8, 0, 13, 3, 4, 14, 7, 5, 11
    .word 10, 15, 4, 2, 7, 12, 9, 5, 6, 1, 13, 14, 0, 11, 3, 8
    .word 9, 14, 15, 5, 2, 8, 12, 3, 7, 0, 4, 10, 1, 13, 11, 6
    .word 4, 3, 2, 12, 9, 5, 15, 10, 11, 14, 1, 7, 6, 0, 8, 13
S_Box_7_Linear:
    .word 4, 11, 2, 14, 15, 0, 8, 13, 3, 12, 9, 7, 5, 10, 6, 1
    .word 13, 0, 11, 7, 4, 9, 1, 10, 14, 3, 5, 12, 2, 15, 8, 6
    .word 1, 4, 11, 13, 12, 3, 7, 14, 10, 15, 6, 8, 0, 5, 9, 2
    .word 6, 11, 13, 8, 1, 4, 10, 7, 9, 5, 0, 15, 14, 2, 3, 12
S_Box_8_Linear:
    .word 13, 2, 8, 4, 6, 15, 11, 1, 10, 9, 3, 14, 5, 0, 12, 7
    .word 1, 15, 13, 8, 10, 3, 7, 4, 12, 5, 6, 11, 0, 14, 9, 2
    .word 7, 11, 4, 1, 9, 12, 14, 2, 0, 6, 10, 13, 15, 3, 5, 8
    .word 2, 1, 14, 7, 4, 10, 8, 13, 15, 12, 9, 0, 3, 5, 6, 11

.text
.globl FullCipher

FullCipher:
    la   t0, KEY_data
    ld   t6, 0(t0)               # t6 = chave mestre (64 bits)
    li   t4, 0                   # t4 = acumulador PC-1 (56 bits)

    # ==========================================================
    # PC-1: Permutacao de 64 -> 56 bits
    # ==========================================================
    # Bit 1: posicao 57 -> destino 55
    srli t5, t6, 7        # Right Shift diretamente da tabela PC-1 (64-57)
    andi t5, t5, 1        # obtem o bit que foi selecionado (64-57)
    slli t5, t5, 55       # Left shift para se encaixar na primeira posição 
    or   t4, t4, t5       # Acumula o resultado parcial

    # Bit 2: posicao 49 -> destino 54
    srli t5, t6, 15       # Right Shift diretamente da tabela PC-1 (64-49) 
    andi t5, t5, 1        # obtem o bit que foi selecionado (64-49) 
    slli t5, t5, 54       # Left shift para se encaixar na primeira posição 
    or   t4, t4, t5       # Acumula o resultado parcial 

    # Bit 3: posicao 41 -> destino 53
    srli t5, t6, 23        # Right Shift diretamente da tabela PC-1 (64-41)    
    andi t5, t5, 1         # obtem o bit que foi selecionado (64-41) 
    slli t5, t5, 53        # Left shift para se encaixar na primeira posição
    or   t4, t4, t5        # Acumula o resultado parcial 

    # Bit 4: posicao 33 -> destino 52
    srli t5, t6, 31
    andi t5, t5, 1
    slli t5, t5, 52
    or   t4, t4, t5

    # Bit 5: posicao 25 -> destino 51
    srli t5, t6, 39
    andi t5, t5, 1
    slli t5, t5, 51
    or   t4, t4, t5

    # Bit 6: posicao 17 -> destino 50
    srli t5, t6, 47
    andi t5, t5, 1
    slli t5, t5, 50
    or   t4, t4, t5

    # Bit 7: posicao 9 -> destino 49
    srli t5, t6, 55
    andi t5, t5, 1
    slli t5, t5, 49
    or   t4, t4, t5

    # Bit 8: posicao 1 -> destino 48
    srli t5, t6, 63
    andi t5, t5, 1
    slli t5, t5, 48
    or   t4, t4, t5

    # Bit 9: posicao 58 -> destino 47
    srli t5, t6, 6
    andi t5, t5, 1
    slli t5, t5, 47
    or   t4, t4, t5

    # Bit 10: posicao 50 -> destino 46
    srli t5, t6, 14
    andi t5, t5, 1
    slli t5, t5, 46
    or   t4, t4, t5

    # Bit 11: posicao 42 -> destino 45
    srli t5, t6, 22
    andi t5, t5, 1
    slli t5, t5, 45
    or   t4, t4, t5

    # Bit 12: posicao 34 -> destino 44
    srli t5, t6, 30
    andi t5, t5, 1
    slli t5, t5, 44
    or   t4, t4, t5

    # Bit 13: posicao 26 -> destino 43
    srli t5, t6, 38
    andi t5, t5, 1
    slli t5, t5, 43
    or   t4, t4, t5

    # Bit 14: posicao 18 -> destino 42
    srli t5, t6, 46
    andi t5, t5, 1
    slli t5, t5, 42
    or   t4, t4, t5

    # Bit 15: posicao 10 -> destino 41
    srli t5, t6, 54
    andi t5, t5, 1
    slli t5, t5, 41
    or   t4, t4, t5

    # Bit 16: posicao 2 -> destino 40
    srli t5, t6, 62
    andi t5, t5, 1
    slli t5, t5, 40
    or   t4, t4, t5

    # Bit 17: posicao 59 -> destino 39
    srli t5, t6, 5
    andi t5, t5, 1
    slli t5, t5, 39
    or   t4, t4, t5

    # Bit 18: posicao 51 -> destino 38
    srli t5, t6, 13
    andi t5, t5, 1
    slli t5, t5, 38
    or   t4, t4, t5

    # Bit 19: posicao 43 -> destino 37
    srli t5, t6, 21
    andi t5, t5, 1
    slli t5, t5, 37
    or   t4, t4, t5

    # Bit 20: posicao 35 -> destino 36
    srli t5, t6, 29
    andi t5, t5, 1
    slli t5, t5, 36
    or   t4, t4, t5

    # Bit 21: posicao 27 -> destino 35
    srli t5, t6, 37
    andi t5, t5, 1
    slli t5, t5, 35
    or   t4, t4, t5

    # Bit 22: posicao 19 -> destino 34
    srli t5, t6, 45
    andi t5, t5, 1
    slli t5, t5, 34
    or   t4, t4, t5

    # Bit 23: posicao 11 -> destino 33
    srli t5, t6, 53
    andi t5, t5, 1
    slli t5, t5, 33
    or   t4, t4, t5

    # Bit 24: posicao 3 -> destino 32
    srli t5, t6, 61
    andi t5, t5, 1
    slli t5, t5, 32
    or   t4, t4, t5

    # Bit 25: posicao 60 -> destino 31
    srli t5, t6, 4
    andi t5, t5, 1
    slli t5, t5, 31
    or   t4, t4, t5

    # Bit 26: posicao 52 -> destino 30
    srli t5, t6, 12
    andi t5, t5, 1
    slli t5, t5, 30
    or   t4, t4, t5

    # Bit 27: posicao 44 -> destino 29
    srli t5, t6, 20
    andi t5, t5, 1
    slli t5, t5, 29
    or   t4, t4, t5

    # Bit 28: posicao 36 -> destino 28
    srli t5, t6, 28
    andi t5, t5, 1
    slli t5, t5, 28
    or   t4, t4, t5

    # Bit 29: posicao 63 -> destino 27
    srli t5, t6, 1
    andi t5, t5, 1
    slli t5, t5, 27
    or   t4, t4, t5

    # Bit 30: posicao 55 -> destino 26
    srli t5, t6, 9
    andi t5, t5, 1
    slli t5, t5, 26
    or   t4, t4, t5

    # Bit 31: posicao 47 -> destino 25
    srli t5, t6, 17
    andi t5, t5, 1
    slli t5, t5, 25
    or   t4, t4, t5

    # Bit 32: posicao 39 -> destino 24
    srli t5, t6, 25
    andi t5, t5, 1
    slli t5, t5, 24
    or   t4, t4, t5

    # Bit 33: posicao 31 -> destino 23
    srli t5, t6, 33
    andi t5, t5, 1
    slli t5, t5, 23
    or   t4, t4, t5

    # Bit 34: posicao 23 -> destino 22
    srli t5, t6, 41
    andi t5, t5, 1
    slli t5, t5, 22
    or   t4, t4, t5

    # Bit 35: posicao 15 -> destino 21
    srli t5, t6, 49
    andi t5, t5, 1
    slli t5, t5, 21
    or   t4, t4, t5

    # Bit 36: posicao 7 -> destino 20
    srli t5, t6, 57
    andi t5, t5, 1
    slli t5, t5, 20
    or   t4, t4, t5

    # Bit 37: posicao 62 -> destino 19
    srli t5, t6, 2
    andi t5, t5, 1
    slli t5, t5, 19
    or   t4, t4, t5

    # Bit 38: posicao 54 -> destino 18
    srli t5, t6, 10
    andi t5, t5, 1
    slli t5, t5, 18
    or   t4, t4, t5

    # Bit 39: posicao 46 -> destino 17
    srli t5, t6, 18
    andi t5, t5, 1
    slli t5, t5, 17
    or   t4, t4, t5

    # Bit 40: posicao 38 -> destino 16
    srli t5, t6, 26
    andi t5, t5, 1
    slli t5, t5, 16
    or   t4, t4, t5

    # Bit 41: posicao 30 -> destino 15
    srli t5, t6, 34
    andi t5, t5, 1
    slli t5, t5, 15
    or   t4, t4, t5

    # Bit 42: posicao 22 -> destino 14
    srli t5, t6, 42
    andi t5, t5, 1
    slli t5, t5, 14
    or   t4, t4, t5

    # Bit 43: posicao 14 -> destino 13
    srli t5, t6, 50
    andi t5, t5, 1
    slli t5, t5, 13
    or   t4, t4, t5

    # Bit 44: posicao 6 -> destino 12
    srli t5, t6, 58
    andi t5, t5, 1
    slli t5, t5, 12
    or   t4, t4, t5

    # Bit 45: posicao 61 -> destino 11
    srli t5, t6, 3
    andi t5, t5, 1
    slli t5, t5, 11
    or   t4, t4, t5

    # Bit 46: posicao 53 -> destino 10
    srli t5, t6, 11
    andi t5, t5, 1
    slli t5, t5, 10
    or   t4, t4, t5

    # Bit 47: posicao 45 -> destino 9
    srli t5, t6, 19
    andi t5, t5, 1
    slli t5, t5, 9
    or   t4, t4, t5

    # Bit 48: posicao 37 -> destino 8
    srli t5, t6, 27
    andi t5, t5, 1
    slli t5, t5, 8
    or   t4, t4, t5

    # Bit 49: posicao 29 -> destino 7
    srli t5, t6, 35
    andi t5, t5, 1
    slli t5, t5, 7
    or   t4, t4, t5

    # Bit 50: posicao 21 -> destino 6
    srli t5, t6, 43
    andi t5, t5, 1
    slli t5, t5, 6
    or   t4, t4, t5

    # Bit 51: posicao 13 -> destino 5
    srli t5, t6, 51
    andi t5, t5, 1
    slli t5, t5, 5
    or   t4, t4, t5

    # Bit 52: posicao 5 -> destino 4
    srli t5, t6, 59
    andi t5, t5, 1
    slli t5, t5, 4
    or   t4, t4, t5

    # Bit 53: posicao 28 -> destino 3
    srli t5, t6, 36
    andi t5, t5, 1
    slli t5, t5, 3
    or   t4, t4, t5

    # Bit 54: posicao 20 -> destino 2
    srli t5, t6, 44
    andi t5, t5, 1
    slli t5, t5, 2
    or   t4, t4, t5

    # Bit 55: posicao 12 -> destino 1
    srli t5, t6, 52
    andi t5, t5, 1
    slli t5, t5, 1
    or   t4, t4, t5

    # Bit 56: posicao 4 -> destino 0
    srli t5, t6, 60
    andi t5, t5, 1
    or   t4, t4, t5

    mv   t6, t4                  # t6 = chave permutada de 56 bits
    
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


    # ==========================================================
    # Split L(28 bits) | R(28 bits)
    # ==========================================================
    srli t4, t6, 28              # t4 = L (28 bits superiores)
    li   t2, 0xFFFFFFF           # Mascara para pegar os 28 bits
    and  t3, t6, t2              # t3 = R (28 bits inferiores)
    la   t5, SUB_keys            # t5 = ponteiro base para subchaves

    # ==========================================================
    # Geracao das 16 subchaves (PC-2 incluido em cada uma)
    # ==========================================================

    # ==========================================================
    # Round 1 (shift acumulado = 1)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 1               # L << 1
    srli t1, t4, 27              # L >> 27
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 1               # R << 1
    srli t0, t3, 27              # R >> 27
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 0(t5)


    # ==========================================================
    # Round 2 (shift acumulado = 2)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 2         # L << 2
    srli t1, t4, 26    # L >> 26
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 2         # R << 2
    srli t0, t3, 26    # R >> 26
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 8(t5)


    # ==========================================================
    # Round 3 (shift acumulado = 4)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 4         # L << 4
    srli t1, t4, 24    # L >> 24
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 4         # R << 4
    srli t0, t3, 24    # R >> 24
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 16(t5)


    # ==========================================================
    # Round 4 (shift acumulado = 6)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 6         # L << 6
    srli t1, t4, 22    # L >> 22
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 6         # R << 6
    srli t0, t3, 22    # R >> 22
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 24(t5)


    # ==========================================================
    # Round 5 (shift acumulado = 8)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 8         # L << 8
    srli t1, t4, 20    # L >> 20
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 8         # R << 8
    srli t0, t3, 20    # R >> 20
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 32(t5)


    # ==========================================================
    # Round 6 (shift acumulado = 10)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 10         # L << 10
    srli t1, t4, 18    # L >> 18
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 10         # R << 10
    srli t0, t3, 18    # R >> 18
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 40(t5)


    # ==========================================================
    # Round 7 (shift acumulado = 12)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 12         # L << 12
    srli t1, t4, 16    # L >> 16
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 12         # R << 12
    srli t0, t3, 16    # R >> 16
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 48(t5)


    # ==========================================================
    # Round 8 (shift acumulado = 14)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 14         # L << 14
    srli t1, t4, 14    # L >> 14
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 14         # R << 14
    srli t0, t3, 14    # R >> 14
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 56(t5)


    # ==========================================================
    # Round 9 (shift acumulado = 15)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 15         # L << 15
    srli t1, t4, 13    # L >> 13
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 15         # R << 15
    srli t0, t3, 13    # R >> 13
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 64(t5)


    # ==========================================================
    # Round 10 (shift acumulado = 17)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 17         # L << 17
    srli t1, t4, 11    # L >> 11
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 17         # R << 17
    srli t0, t3, 11    # R >> 11
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 72(t5)


    # ==========================================================
    # Round 11 (shift acumulado = 19)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 19         # L << 19
    srli t1, t4, 9    # L >> 9
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 19         # R << 19
    srli t0, t3, 9    # R >> 9
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 80(t5)


    # ==========================================================
    # Round 12 (shift acumulado = 21)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 21         # L << 21
    srli t1, t4, 7    # L >> 7
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 21         # R << 21
    srli t0, t3, 7    # R >> 7
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 88(t5)


    # ==========================================================
    # Round 13 (shift acumulado = 23)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 23         # L << 23
    srli t1, t4, 5    # L >> 5
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 23         # R << 23
    srli t0, t3, 5    # R >> 5
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 96(t5)


    # ==========================================================
    # Round 14 (shift acumulado = 25)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 25         # L << 25
    srli t1, t4, 3    # L >> 3
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 25         # R << 25
    srli t0, t3, 3    # R >> 3
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 104(t5)


    # ==========================================================
    # Round 15 (shift acumulado = 27)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 27         # L << 27
    srli t1, t4, 1    # L >> 1
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 27         # R << 27
    srli t0, t3, 1    # R >> 1
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 112(t5)


    # ==========================================================
    # Round 16 (shift acumulado = 0)
    # ==========================================================
    # -- Left shift circular de L e R (28 bits cada) --
    slli t2, t4, 0         # L << 0
    srli t1, t4, 28    # L >> 28
    or   t1, t1, t2              # t1 = L circular shift

    slli t2, t3, 0         # R << 0
    srli t0, t3, 28    # R >> 28
    or   t0, t0, t2              # t0 = R circular shift

    # -- Combina L|R em 56 bits --
    slli t1, t1, 28              # posiciona L nos bits 55..28
    or   t1, t1, t0              # t1 = bloco de 56 bits combinado

    # -- PC-2: Permutacao de 56 -> 48 bits --
    li   t2, 0                   # t2 = acumulador da subchave (48 bits)
    srli t0, t1, 42       # bit 14 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 47
    or   t2, t2, t0
    srli t0, t1, 39       # bit 17 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 46
    or   t2, t2, t0
    srli t0, t1, 45       # bit 11 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 45
    or   t2, t2, t0
    srli t0, t1, 32       # bit 24 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 44
    or   t2, t2, t0
    srli t0, t1, 55       # bit 1 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 43
    or   t2, t2, t0
    srli t0, t1, 51       # bit 5 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 42
    or   t2, t2, t0
    srli t0, t1, 53       # bit 3 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 41
    or   t2, t2, t0
    srli t0, t1, 28       # bit 28 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 40
    or   t2, t2, t0
    srli t0, t1, 41       # bit 15 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 39
    or   t2, t2, t0
    srli t0, t1, 50       # bit 6 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 38
    or   t2, t2, t0
    srli t0, t1, 35       # bit 21 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 37
    or   t2, t2, t0
    srli t0, t1, 46       # bit 10 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 36
    or   t2, t2, t0
    srli t0, t1, 33       # bit 23 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 35
    or   t2, t2, t0
    srli t0, t1, 37       # bit 19 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 34
    or   t2, t2, t0
    srli t0, t1, 44       # bit 12 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 33
    or   t2, t2, t0
    srli t0, t1, 52       # bit 4 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t2, t2, t0
    srli t0, t1, 30       # bit 26 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 31
    or   t2, t2, t0
    srli t0, t1, 48       # bit 8 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 30
    or   t2, t2, t0
    srli t0, t1, 40       # bit 16 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 29
    or   t2, t2, t0
    srli t0, t1, 49       # bit 7 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 28
    or   t2, t2, t0
    srli t0, t1, 29       # bit 27 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 27
    or   t2, t2, t0
    srli t0, t1, 36       # bit 20 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 26
    or   t2, t2, t0
    srli t0, t1, 43       # bit 13 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 25
    or   t2, t2, t0
    srli t0, t1, 54       # bit 2 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 24
    or   t2, t2, t0
    srli t0, t1, 15       # bit 41 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 23
    or   t2, t2, t0
    srli t0, t1, 4       # bit 52 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 22
    or   t2, t2, t0
    srli t0, t1, 25       # bit 31 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 21
    or   t2, t2, t0
    srli t0, t1, 19       # bit 37 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 20
    or   t2, t2, t0
    srli t0, t1, 9       # bit 47 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 19
    or   t2, t2, t0
    srli t0, t1, 1       # bit 55 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 18
    or   t2, t2, t0
    srli t0, t1, 26       # bit 30 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 17
    or   t2, t2, t0
    srli t0, t1, 16       # bit 40 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 16
    or   t2, t2, t0
    srli t0, t1, 5       # bit 51 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 15
    or   t2, t2, t0
    srli t0, t1, 11       # bit 45 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 14
    or   t2, t2, t0
    srli t0, t1, 23       # bit 33 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 13
    or   t2, t2, t0
    srli t0, t1, 8       # bit 48 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 12
    or   t2, t2, t0
    srli t0, t1, 12       # bit 44 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 11
    or   t2, t2, t0
    srli t0, t1, 7       # bit 49 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 10
    or   t2, t2, t0
    srli t0, t1, 17       # bit 39 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 9
    or   t2, t2, t0
    srli t0, t1, 0       # bit 56 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 8
    or   t2, t2, t0
    srli t0, t1, 22       # bit 34 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 7
    or   t2, t2, t0
    srli t0, t1, 3       # bit 53 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 6
    or   t2, t2, t0
    srli t0, t1, 10       # bit 46 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 5
    or   t2, t2, t0
    srli t0, t1, 14       # bit 42 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 4
    or   t2, t2, t0
    srli t0, t1, 6       # bit 50 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 3
    or   t2, t2, t0
    srli t0, t1, 20       # bit 36 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 2
    or   t2, t2, t0
    srli t0, t1, 27       # bit 29 da chave de 56
    andi t0, t0, 1
    slli t0, t0, 1
    or   t2, t2, t0
    srli t0, t1, 24       # bit 32 da chave de 56
    andi t0, t0, 1
    or   t2, t2, t0

    # -- Salva subchave de 48 bits na RAM --
    sd   t2, 120(t5)

# --------------------------------------------------------------
# Cipher: Input a0 = bloco de 64 bits
# Output a0 = bloco cifrado de 64 bits
# --------------------------------------------------------------

    li a0, 0x123456789ABCDEF
    
    addi sp, sp, -48
    sd   ra, 40(sp)
    sd   s10, 32(sp)     # salva L
    sd   s11, 24(sp)     # salva R
    sd   s9, 16(sp)      # ponteiro chaves
    sd   s8, 8(sp)

    # ==========================================================
    # Initial Permutation (IP)
    # ==========================================================
    li   t4, 0
    srli t0, a0, 6
    andi t0, t0, 1
    slli t0, t0, 63
    or   t4, t4, t0
    srli t0, a0, 14
    andi t0, t0, 1
    slli t0, t0, 62
    or   t4, t4, t0
    srli t0, a0, 22
    andi t0, t0, 1
    slli t0, t0, 61
    or   t4, t4, t0
    srli t0, a0, 30
    andi t0, t0, 1
    slli t0, t0, 60
    or   t4, t4, t0
    srli t0, a0, 38
    andi t0, t0, 1
    slli t0, t0, 59
    or   t4, t4, t0
    srli t0, a0, 46
    andi t0, t0, 1
    slli t0, t0, 58
    or   t4, t4, t0
    srli t0, a0, 54
    andi t0, t0, 1
    slli t0, t0, 57
    or   t4, t4, t0
    srli t0, a0, 62
    andi t0, t0, 1
    slli t0, t0, 56
    or   t4, t4, t0
    srli t0, a0, 4
    andi t0, t0, 1
    slli t0, t0, 55
    or   t4, t4, t0
    srli t0, a0, 12
    andi t0, t0, 1
    slli t0, t0, 54
    or   t4, t4, t0
    srli t0, a0, 20
    andi t0, t0, 1
    slli t0, t0, 53
    or   t4, t4, t0
    srli t0, a0, 28
    andi t0, t0, 1
    slli t0, t0, 52
    or   t4, t4, t0
    srli t0, a0, 36
    andi t0, t0, 1
    slli t0, t0, 51
    or   t4, t4, t0
    srli t0, a0, 44
    andi t0, t0, 1
    slli t0, t0, 50
    or   t4, t4, t0
    srli t0, a0, 52
    andi t0, t0, 1
    slli t0, t0, 49
    or   t4, t4, t0
    srli t0, a0, 60
    andi t0, t0, 1
    slli t0, t0, 48
    or   t4, t4, t0
    srli t0, a0, 2
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, a0, 10
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, a0, 18
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, a0, 26
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, a0, 34
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, a0, 42
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, a0, 50
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, a0, 58
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, a0, 0
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, a0, 8
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, a0, 16
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, a0, 24
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, a0, 32
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, a0, 40
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, a0, 48
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, a0, 56
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, a0, 7
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, a0, 15
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, a0, 23
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, a0, 31
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, a0, 39
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, a0, 47
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, a0, 55
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, a0, 63
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, a0, 5
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, a0, 13
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, a0, 21
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, a0, 29
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, a0, 37
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, a0, 45
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, a0, 53
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, a0, 61
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, a0, 3
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, a0, 11
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, a0, 19
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, a0, 27
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, a0, 35
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, a0, 43
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, a0, 51
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, a0, 59
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, a0, 1
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, a0, 9
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, a0, 17
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, a0, 25
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, a0, 33
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, a0, 41
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, a0, 49
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, a0, 57
    andi t0, t0, 1
    or   t4, t4, t0
    mv   s10, t4         # s10 = L0 (32 bits superiores)
    li   t0, 0x00000000FFFFFFFF
    and  s11, t4, t0     # s11 = R0 (32 bits inferiores)
    srli s10, s10, 32
    la   s9, SUB_keys    # s9 = ponteiro para subchaves

    # ==========================================================
    # 16 Rounds Feistel - TOTALMENTE DESENROLADOS
    # ==========================================================

    # ==========================================================
    # Round 1
    # ==========================================================
    ld   t6, 0(s9)    # t6 = K1 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 2
    # ==========================================================
    ld   t6, 8(s9)    # t6 = K2 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 3
    # ==========================================================
    ld   t6, 16(s9)    # t6 = K3 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 4
    # ==========================================================
    ld   t6, 24(s9)    # t6 = K4 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 5
    # ==========================================================
    ld   t6, 32(s9)    # t6 = K5 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 6
    # ==========================================================
    ld   t6, 40(s9)    # t6 = K6 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 7
    # ==========================================================
    ld   t6, 48(s9)    # t6 = K7 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 8
    # ==========================================================
    ld   t6, 56(s9)    # t6 = K8 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 9
    # ==========================================================
    ld   t6, 64(s9)    # t6 = K9 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 10
    # ==========================================================
    ld   t6, 72(s9)    # t6 = K10 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 11
    # ==========================================================
    ld   t6, 80(s9)    # t6 = K11 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 12
    # ==========================================================
    ld   t6, 88(s9)    # t6 = K12 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 13
    # ==========================================================
    ld   t6, 96(s9)    # t6 = K13 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 14
    # ==========================================================
    ld   t6, 104(s9)    # t6 = K14 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 15
    # ==========================================================
    ld   t6, 112(s9)    # t6 = K15 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Round 16
    # ==========================================================
    ld   t6, 120(s9)    # t6 = K16 (48 bits)
    # -- E-expansao (32 -> 48 bits) --
    li   t4, 0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 47
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    slli t0, t0, 46
    or   t4, t4, t0
    srli t0, s11, 30
    andi t0, t0, 1
    slli t0, t0, 45
    or   t4, t4, t0
    srli t0, s11, 29
    andi t0, t0, 1
    slli t0, t0, 44
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 43
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 42
    or   t4, t4, t0
    srli t0, s11, 28
    andi t0, t0, 1
    slli t0, t0, 41
    or   t4, t4, t0
    srli t0, s11, 27
    andi t0, t0, 1
    slli t0, t0, 40
    or   t4, t4, t0
    srli t0, s11, 26
    andi t0, t0, 1
    slli t0, t0, 39
    or   t4, t4, t0
    srli t0, s11, 25
    andi t0, t0, 1
    slli t0, t0, 38
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 37
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 36
    or   t4, t4, t0
    srli t0, s11, 24
    andi t0, t0, 1
    slli t0, t0, 35
    or   t4, t4, t0
    srli t0, s11, 23
    andi t0, t0, 1
    slli t0, t0, 34
    or   t4, t4, t0
    srli t0, s11, 22
    andi t0, t0, 1
    slli t0, t0, 33
    or   t4, t4, t0
    srli t0, s11, 21
    andi t0, t0, 1
    slli t0, t0, 32
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, s11, 20
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, s11, 19
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, s11, 18
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, s11, 17
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, s11, 16
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, s11, 15
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, s11, 14
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, s11, 13
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, s11, 12
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, s11, 11
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, s11, 10
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, s11, 9
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, s11, 8
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, s11, 7
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, s11, 6
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, s11, 5
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, s11, 4
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, s11, 3
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, s11, 2
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, s11, 1
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, s11, 0
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, s11, 31
    andi t0, t0, 1
    or   t4, t4, t0
    # -- XOR com chave --
    xor  t4, t4, t6
    # -- S-boxes (48 -> 32 bits) --
    li   t5, 0           # t5 = acumulador resultado S-boxes
    # S-box 1
    srli t0, t4, 42
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_1_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 28
    or   t5, t5, t0
    # S-box 2
    srli t0, t4, 36
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_2_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 24
    or   t5, t5, t0
    # S-box 3
    srli t0, t4, 30
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_3_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 20
    or   t5, t5, t0
    # S-box 4
    srli t0, t4, 24
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_4_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 16
    or   t5, t5, t0
    # S-box 5
    srli t0, t4, 18
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_5_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 12
    or   t5, t5, t0
    # S-box 6
    srli t0, t4, 12
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_6_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 8
    or   t5, t5, t0
    # S-box 7
    srli t0, t4, 6
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_7_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    slli t0, t0, 4
    or   t5, t5, t0
    # S-box 8
    srli t0, t4, 0
    andi t0, t0, 63
    slli t0, t0, 2
    la   t1, S_Box_8_Linear
    add  t1, t1, t0
    lw   t0, 0(t1)
    or   t5, t5, t0
    # -- P-permutacao (32 -> 32 bits) --
    li   t4, 0
    srli t0, t5, 16
    andi t0, t0, 1
    slli t0, t0, 31
    or   t4, t4, t0
    srli t0, t5, 25
    andi t0, t0, 1
    slli t0, t0, 30
    or   t4, t4, t0
    srli t0, t5, 12
    andi t0, t0, 1
    slli t0, t0, 29
    or   t4, t4, t0
    srli t0, t5, 11
    andi t0, t0, 1
    slli t0, t0, 28
    or   t4, t4, t0
    srli t0, t5, 3
    andi t0, t0, 1
    slli t0, t0, 27
    or   t4, t4, t0
    srli t0, t5, 20
    andi t0, t0, 1
    slli t0, t0, 26
    or   t4, t4, t0
    srli t0, t5, 4
    andi t0, t0, 1
    slli t0, t0, 25
    or   t4, t4, t0
    srli t0, t5, 15
    andi t0, t0, 1
    slli t0, t0, 24
    or   t4, t4, t0
    srli t0, t5, 31
    andi t0, t0, 1
    slli t0, t0, 23
    or   t4, t4, t0
    srli t0, t5, 17
    andi t0, t0, 1
    slli t0, t0, 22
    or   t4, t4, t0
    srli t0, t5, 9
    andi t0, t0, 1
    slli t0, t0, 21
    or   t4, t4, t0
    srli t0, t5, 6
    andi t0, t0, 1
    slli t0, t0, 20
    or   t4, t4, t0
    srli t0, t5, 27
    andi t0, t0, 1
    slli t0, t0, 19
    or   t4, t4, t0
    srli t0, t5, 14
    andi t0, t0, 1
    slli t0, t0, 18
    or   t4, t4, t0
    srli t0, t5, 1
    andi t0, t0, 1
    slli t0, t0, 17
    or   t4, t4, t0
    srli t0, t5, 22
    andi t0, t0, 1
    slli t0, t0, 16
    or   t4, t4, t0
    srli t0, t5, 30
    andi t0, t0, 1
    slli t0, t0, 15
    or   t4, t4, t0
    srli t0, t5, 24
    andi t0, t0, 1
    slli t0, t0, 14
    or   t4, t4, t0
    srli t0, t5, 8
    andi t0, t0, 1
    slli t0, t0, 13
    or   t4, t4, t0
    srli t0, t5, 18
    andi t0, t0, 1
    slli t0, t0, 12
    or   t4, t4, t0
    srli t0, t5, 0
    andi t0, t0, 1
    slli t0, t0, 11
    or   t4, t4, t0
    srli t0, t5, 5
    andi t0, t0, 1
    slli t0, t0, 10
    or   t4, t4, t0
    srli t0, t5, 29
    andi t0, t0, 1
    slli t0, t0, 9
    or   t4, t4, t0
    srli t0, t5, 23
    andi t0, t0, 1
    slli t0, t0, 8
    or   t4, t4, t0
    srli t0, t5, 13
    andi t0, t0, 1
    slli t0, t0, 7
    or   t4, t4, t0
    srli t0, t5, 19
    andi t0, t0, 1
    slli t0, t0, 6
    or   t4, t4, t0
    srli t0, t5, 2
    andi t0, t0, 1
    slli t0, t0, 5
    or   t4, t4, t0
    srli t0, t5, 26
    andi t0, t0, 1
    slli t0, t0, 4
    or   t4, t4, t0
    srli t0, t5, 10
    andi t0, t0, 1
    slli t0, t0, 3
    or   t4, t4, t0
    srli t0, t5, 21
    andi t0, t0, 1
    slli t0, t0, 2
    or   t4, t4, t0
    srli t0, t5, 28
    andi t0, t0, 1
    slli t0, t0, 1
    or   t4, t4, t0
    srli t0, t5, 7
    andi t0, t0, 1
    or   t4, t4, t0
    # -- Feistel swap --
    xor  t4, s10, t4     # t4 = L xor F(R) = novo R
    mv   s10, s11        # novo L = R antigo
    mv   s11, t4         # novo R = resultado

    # ==========================================================
    # Final Permutation (FP)
    # ==========================================================
    # Combina L|R (note: apos 16 rounds, nao fazemos swap final)
    slli t0, s10, 32
    li   t1, 0xFFFFFFFF
    and  t2, s11, t1
    or   t0, t0, t2      # t0 = R16 | L16 (64 bits concatenados)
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

    ld   s8, 8(sp)
    ld   s9, 16(sp)
    ld   s11, 24(sp)
    ld   s10, 32(sp)
    ld   ra, 40(sp)
    addi sp, sp, 48
    ret
