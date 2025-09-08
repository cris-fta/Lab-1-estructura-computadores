.data
    msg_pedir_n: .asciiz "¿Cuantos numeros desea comparar? (Entre 3 y 5 números): "
    msg_error:   .asciiz "Error. Solo puede elegir entre 3 y 5 numeros.\n"
    msg_ingrese: .asciiz "Ingrese un numero: "
    msg_result:  .asciiz "El numero menor es: "
    salto:       .asciiz "\n"

.text
.globl main

main:
   
    # Aquí se pide al usuario la cantidad de números que quiere comparar
    
    li $v0, 4              # Se imprime el mensaje
    la $a0, msg_pedir_n
    syscall

    li $v0, 5              # leer el numero entero
    syscall
    move $t0, $v0          # $t0 = cantidad de numeros a comparar

    # Se valida el rango que es entre 3 y 5 números
    blt $t0, 3, error      
    bgt $t0, 5, error      

    # Inicializar variables
    
    li $t1, 0              
    li $t2, 2147483647     

loop_ingreso:
    # Pide el número
    li $v0, 4
    la $a0, msg_ingrese
    syscall

    li $v0, 5
    syscall
    move $t3, $v0          # $t3 = número ingresado

    # Se compara con el menor actual
    bge $t3, $t2, no_cambiar
    move $t2, $t3          # actualizar menor si $t3 < $t2

no_cambiar:
    addi $t1, $t1, 1      
    blt $t1, $t0, loop_ingreso   

    # Mostrar resultado final
   
    li $v0, 4
    la $a0, msg_result
    syscall

    li $v0, 1              # imprimir menor encontrado
    move $a0, $t2
    syscall

    li $v0, 4
    la $a0, salto
    syscall

    j fin

# Manejo de error en caso de que la cantidad no esté entre 3 y 5 valores o números

error:
    li $v0, 4
    la $a0, msg_error
    syscall

fin:
    li $v0, 10             # salir del programa
    syscall
