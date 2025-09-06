.data
msg_n:   .asciiz "Cuantos numeros desea comparar? (3 a 5): "
msg_num: .asciiz "Ingrese un numero: "
msg_res: .asciiz "El numero MAYOR es: "
msg_err: .asciiz "Error: solo puede comparar entre 3 y 5 numeros.\n"

.text
.globl main
main:
    # Pedir cantidad de numeros
    li $v0, 4
    la $a0, msg_n
    syscall

    li $v0, 5       # leer entero
    syscall
    move $t0, $v0   # $t0 = cantidad de numeros

    # Validar minimo 3
    li $t1, 3
    slt $t2, $t0, $t1   # t2 = 1 si t0 < 3
    bne $t2, $zero, error

    # Validar maximo 5
    li $t1, 6
    slt $t2, $t0, $t1   # t2 = 1 si t0 < 6
    beq $t2, $zero, error

    # Leer primer numero
    li $v0, 4
    la $a0, msg_num
    syscall

    li $v0, 5
    syscall
    move $t3, $v0   # $t3 = mayor actual

    li $t4, 1       # contador = 1

loop:
    beq $t4, $t0, mostrar   # si contador == cantidad, salir

    # Pedir numero
    li $v0, 4
    la $a0, msg_num
    syscall

    li $v0, 5
    syscall
    move $t5, $v0   # $t5 = numero ingresado

    # Comparar: si $t5 > $t3, actualizar mayor
    slt $t6, $t3, $t5   # t6 = 1 si t3 < t5
    beq $t6, $zero, skip
    move $t3, $t5


skip:
    addi $t4, $t4, 1
    j loop

mostrar:
    li $v0, 4
    la $a0, msg_res
    syscall

    li $v0, 1
    move $a0, $t3
    syscall

    j exit

error:
    li $v0, 4
    la $a0, msg_err
    syscall

exit:
    li $v0, 10
    syscall
