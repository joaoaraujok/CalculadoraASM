.data
    menu_msg:     .asciiz "\n=== CALCULADORA ===\n1 - Soma\n2 - Subtracao\n3 - Multiplicacao\n4 - Divisao\n5 - Radiciacao\n0 - Sair\nEscolha uma opcao: "
    msg_num1:     .asciiz "Digite o primeiro numero: "
    msg_num2:     .asciiz "Digite o segundo numero: "
    msg_res:      .asciiz "Resultado: "
    msg_nao_impl: .asciiz "Operacao ainda nao implementada.\n"
    msg_invalida: .asciiz "Opcao invalida.\n"
    msg_sair:     .asciiz "Encerrando...\n"
    quebra:       .asciiz "\n"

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

    add $t3, $t1, $t2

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

    sub $t3, $t1, $t2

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

    mul $t3, $t1, $t2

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
    # TODO: implementar divisao entre dois numeros
    li $v0, 4
    la $a0, msg_nao_impl
    syscall
    j menu

radiciacao:
    # TODO: implementar radiciacao
    li $v0, 4
    la $a0, msg_nao_impl
    syscall
    j menu

sair:
    li $v0, 4
    la $a0, msg_sair
    syscall

    li $v0, 10
    syscall
