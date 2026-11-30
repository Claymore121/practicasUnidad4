;Lenguajes de Interfaz
;Alumno: Luis angel lopez ibarra
;Docente: Dr. José Luis Medina Jiménez
;Descripción: Programa que detecta las unidades de almacenamiento conectadas al equipo,
;              usando GetLogicalDrives


INCLUDE Irvine32.inc

GetLogicalDrives PROTO STDCALL                       

.data
TITULO BYTE "UNIDADES DISPONIBLES",0                                   
AVISO BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR",0  ; instruccion para actualizar
SALIDA BYTE "PRESIONE ESC PARA TERMINAR",0                              ; instruccion para salir
ERROR_MSG BYTE "ERROR AL LEER LAS UNIDADES",0                           ; mensaje si falla la lectura
UNIDAD BYTE "A:\",0                                                     ; plantilla "X:\", la letra se va modificando
mascara DWORD ?                                                         ; copia de trabajo de la mascara de unidades

.code
main PROC

Actualizar:
    ; Redibujar la pantalla con el titulo de la lista
    call Clrscr
    mov edx, OFFSET TITULO
    call WriteString
    call Crlf
    call Crlf

    ; Pedir a Windows la mascara de unidades logicas (resultado en EAX)
    INVOKE GetLogicalDrives
    cmp eax, 0                  
    je ErrorLectura

    mov mascara, eax            ; guardar la mascara para ir desplazandola
    mov UNIDAD, "A"             ; empezar la revision desde la unidad A:

Revisar:
    ; Probar el bit menos significativo: 1 = la unidad actual existe
    test mascara, 1
    jz Siguiente                ; si es 0, no se imprime y se pasa a la siguiente

    mov edx, OFFSET UNIDAD      ; imprimir la unidad detectada, por ejemplo "E:\"
    call WriteString
    call Crlf

Siguiente:
    ; Pasar al siguiente bit de la mascara y a la siguiente letra
    shr mascara, 1
    inc UNIDAD

    cmp UNIDAD, "Z"             
    jbe Revisar

Esperar:
    ; Mostrar las instrucciones de uso
    call Crlf

    mov edx, OFFSET AVISO
    call WriteString
    call Crlf

    mov edx, OFFSET SALIDA
    call WriteString
    call Crlf

    ; Esperar a que el usuario presione una tecla (queda en AL)
    call ReadChar

    ; ESC tiene codigo ASCII 27: si se presiono, salir del programa
    cmp al, 27
    je Terminar

    ; Con cualquier otra tecla se vuelve a leer la lista de unidades
    jmp Actualizar

ErrorLectura:
    ; Avisar que no se pudieron leer las unidades y pasar a esperar una tecla
    mov edx, OFFSET ERROR_MSG
    call WriteString
    call Crlf
    jmp Esperar

Terminar:
    exit                        

main ENDP
END main
