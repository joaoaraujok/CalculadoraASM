.data
    menu_msg:     .asciiz "\n=== CALCULADORA ===\n1 - Soma\n2 - Subtracao\n3 - Multiplicacao\n4 - Divisao\n5 - Radiciacao\n0 - Sair\nEscolha uma opcao: "
    msg_num1:     .asciiz "Digite o primeiro numero: "
    msg_num2:     .asciiz "Digite o segundo numero: "
    msg_res:      .asciiz "Resultado: "
    msg_nao_impl: .asciiz "Operacao ainda nao implementada.\n"
    msg_invalida: .asciiz "Opcao invalida.\n"
    msg_sair:     .asciiz "Encerrando...\n"
    quebra:       .asciiz "\n"
    msg_num:      .asciiz "Digite um numero: "
    msg_resto:    .asciiz "Resto: "
    msg_div_zero: .asciiz "Erro: divisao por zero.\n"
    msg_negativo: .asciiz "Erro: nao existe raiz quadrada real de numero negativo.\n"
    msg_aprox:    .asciiz " (parte inteira, a raiz nao e exata)"
    msg_overflow: .asciiz "Erro: o resultado ultrapassa o limite de 32 bits (overflow).\n"

.text
.globl main

main:
menu:
    li $v0, 4
    la $a0, menu_msg
    syscall

    li $v0, 5
    syscall
    move $t0, $v0

    beq $t0, 0, sair
    beq $t0, 1, soma
    beq $t0, 2, subtracao
    beq $t0, 3, multiplicacao
    beq $t0, 4, divisao
    beq $t0, 5, radiciacao

    li $v0, 4
    la $a0, msg_invalida
    syscall
    j menu

soma:
    li $v0, 4
    la $a0, msg_num1
    syscall
    li $v0, 5
    syscall
    move $t1, $v0

    li $v0, 4
    la $a0, msg_num2
    syscall
    li $v0, 5
    syscall
    move $t2, $v0

    addu $t3, $t1, $t2

    # Overflow: operandos com o mesmo sinal e resultado com sinal diferente
    xor $t4, $t1, $t3
    xor $t5, $t2, $t3
    and $t4, $t4, $t5
    bltz $t4, overflow

    li $v0, 4
    la $a0, msg_res
    syscall

    li $v0, 1
    move $a0, $t3
    syscall

    li $v0, 4
    la $a0, quebra
    syscall
    j menu

subtracao:
    li $v0, 4
    la $a0, msg_num1
    syscall
    li $v0, 5
    syscall
    move $t1, $v0

    li $v0, 4
    la $a0, msg_num2
    syscall
    li $v0, 5
    syscall
    move $t2, $v0

    subu $t3, $t1, $t2

    # Overflow: operandos com sinais diferentes e resultado com sinal diferente do primeiro
    xor $t4, $t1, $t2
    xor $t5, $t1, $t3
    and $t4, $t4, $t5
    bltz $t4, overflow

    li $v0, 4
    la $a0, msg_res
    syscall

    li $v0, 1
    move $a0, $t3
    syscall

    li $v0, 4
    la $a0, quebra
    syscall
    j menu

multiplicacao:
    li $v0, 4
    la $a0, msg_num1
    syscall
    li $v0, 5
    syscall
    move $t1, $v0

    li $v0, 4
    la $a0, msg_num2
    syscall
    li $v0, 5
    syscall
    move $t2, $v0

    mult $t1, $t2
    mflo $t3

    # Overflow: os 32 bits altos (HI) precisam ser so a extensao de sinal do LO
    mfhi $t4
    sra $t5, $t3, 31
    bne $t4, $t5, overflow

    li $v0, 4
    la $a0, msg_res
    syscall

    li $v0, 1
    move $a0, $t3
    syscall

    li $v0, 4
    la $a0, quebra
    syscall
    j menu

divisao:
    li $v0, 4
    la $a0, msg_num1
    syscall
    li $v0, 5
    syscall
    move $t1, $v0

    li $v0, 4
    la $a0, msg_num2
    syscall
    li $v0, 5
    syscall
    move $t2, $v0

    # Divisor zero: o MIPS nao acusa erro, o resultado ficaria indefinido
    beq $t2, $zero, div_zero

    # Unico caso de overflow na divisao: -2147483648 / -1
    li $t4, -1
    bne $t2, $t4, div_ok
    li $t4, 0x80000000
    beq $t1, $t4, overflow

div_ok:
    div $t1, $t2
    mflo $t3            # quociente
    mfhi $t4            # resto

    li $v0, 4
    la $a0, msg_res
    syscall

    li $v0, 1
    move $a0, $t3
    syscall

    li $v0, 4
    la $a0, quebra
    syscall

    li $v0, 4
    la $a0, msg_resto
    syscall

    li $v0, 1
    move $a0, $t4
    syscall

    li $v0, 4
    la $a0, quebra
    syscall
    j menu

div_zero:
    li $v0, 4
    la $a0, msg_div_zero
    syscall
    j menu

radiciacao:
    li $v0, 4
    la $a0, msg_num
    syscall
    li $v0, 5
    syscall
    move $t1, $v0

    bltz $t1, raiz_negativo

    # Raiz quadrada inteira: maior k tal que k*k <= n
    li $t3, 0           # k = 0
raiz_loop:
    addiu $t4, $t3, 1   # k + 1
    multu $t4, $t4
    mflo $t5            # (k + 1)^2
    sltu $t6, $t1, $t5  # n < (k + 1)^2 ?
    bne $t6, $zero, raiz_fim
    move $t3, $t4       # k = k + 1
    j raiz_loop

raiz_fim:
    li $v0, 4
    la $a0, msg_res
    syscall

    li $v0, 1
    move $a0, $t3
    syscall

    # Avisa quando a raiz nao e exata
    mul $t5, $t3, $t3
    beq $t5, $t1, raiz_exata
    li $v0, 4
    la $a0, msg_aprox
    syscall
raiz_exata:
    li $v0, 4
    la $a0, quebra
    syscall
    j menu

raiz_negativo:
    li $v0, 4
    la $a0, msg_negativo
    syscall
    j menu

overflow:
    li $v0, 4
    la $a0, msg_overflow
    syscall
    j menu

sair:
    li $v0, 4
    la $a0, msg_sair
    syscall

    li $v0, 10
    syscall
