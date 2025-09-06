.data
msg_n:   .asciiz "Cuantos numeros de Fibonacci desea generar?: "
msg_res: .asciiz "\nSerie Fibonacci: "
msg_sum: .asciiz "\nLa suma de la serie es: "

.text
.globl main
main:
    # Pedir cantidad de numeros
    li $v0, 4
    la $a0, msg_n
    syscall

    li $v0, 5
    syscall
    move $t0, $v0       # $t0 = cantidad de numeros

    # Inicializar primeros valores de Fibonacci
    li $t1, 0           # f0
    li $t2, 1           # f1
    li $t3, 0           # contador
    li $t4, 0           # suma

    # Imprimir encabezado
    li $v0, 4
    la $a0, msg_res
    syscall

loop:
    beq $t3, $t0, mostrar_suma   # si contador == n, salir

    # Imprimir valor actual (f0)
    li $v0, 1
    move $a0, $t1
    syscall

    # Imprimir espacio
    li $v0, 11
    li $a0, 32          # ASCII espacio
    syscall

    # Acumular suma
    add $t4, $t4, $t1

    # Calcular siguiente Fibonacci
    add $t5, $t1, $t2   # f2 = f0 + f1
    move $t1, $t2       # f0 = f1
    move $t2, $t5       # f1 = f2

    # Incrementar contador
    addi $t3, $t3, 1
    j loop

mostrar_suma:
    # Imprimir mensaje de suma
    li $v0, 4
    la $a0, msg_sum
    syscall

    # Imprimir suma
    li $v0, 1
    move $a0, $t4
    syscall

    # Salir
    li $v0, 10
    syscall
