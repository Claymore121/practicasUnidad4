;Lenguajes de Interfaz
;Alumno: Luis angel lopez ibarra
;Docente: Dr. José Luis Medina Jiménez
;Descripción: Modulo en ensamblador para la practica de programacion hibrida

INCLUDE Irvine32.inc
option casemap:none           

.data                           
.code

; Sumar(primero, segundo): regresa primero + segundo en EAX
Sumar PROC STDCALL PUBLIC primero:SDWORD, segundo:SDWORD

    mov eax, primero            ; cargar el primer numero en EAX
    add eax, segundo            ; sumarle el segundo, el resultado queda en EAX

    ret                         ; volver al programa que llamo, el valor de retorno va en EAX

Sumar ENDP

END                             
