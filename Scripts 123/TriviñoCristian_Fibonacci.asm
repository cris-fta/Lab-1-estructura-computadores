.data
    msg_pedir_n: .asciiz "¿Cuantos numeros de la serie Fibonacci deseas generar?: "
    msg_result:  .asciiz "La serie sería: "
    msg_suma:    .asciiz "La suma de los numeros es: "
    coma:        .asciiz ", "
    salto:       .asciiz "\n"

.text
.globl main

main:
   
    # Se pide al usuario cuántos números de Fibonacci desea
    
    li $v0, 4
    la $a0, msg_pedir_n
    syscall

    li $v0, 5
    syscall
    move $t0, $v0          # $t0 = sería la cantidad de numeros a generar

    
    # Se incian las variables

    li $t1, 0              # primer numero de la serie
    li $t2, 1              # segundo numero de la serie
    li $t3, 0              # contador
    li $t4, 0              # suma acumulada

    # Imprimir el encabezado
    li $v0, 4
    la $a0, msg_result
    syscall

loop_fib:
    # Esta parte sirve para la verificación si ya generamos todos
    beq $t3, $t0, fin_fib

    # Se imprime el numero actual (t1)
    li $v0, 1
    move $a0, $t1
    syscall

    # se imprime la coma si no es el último
    addi $t3, $t3, 1
    beq $t3, $t0, skip_coma

    li $v0, 4
    la $a0, coma
    syscall

skip_coma:
    # Acumular en la suma
    add $t4, $t4, $t1

    # Con esto se calcula el número siguiente: t1 + t2
    add $t5, $t1, $t2
    move $t1, $t2
    move $t2, $t5

    j loop_fib

fin_fib:
    # Salto de linea
    li $v0, 4
    la $a0, salto
    syscall

    # 	Se muestra la suma
    li $v0, 4
    la $a0, msg_suma
    syscall

    li $v0, 1
    move $a0, $t4
    syscall

    li $v0, 4
    la $a0, salto
    syscall

    # Salir
    li $v0, 10
    syscall
