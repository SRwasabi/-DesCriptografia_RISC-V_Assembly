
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
# Output:    a0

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