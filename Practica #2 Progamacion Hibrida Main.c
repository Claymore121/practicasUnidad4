//Lenguajes de Interfaz
//Alumno: Luis angel lopez ibarra
//Docente: Dr. Jose Luis Medina Jimenez
//Descripcion: Programa en C que llama a la funcion Sumar, escrita en
//             ensamblador, con los numeros 20 y 13 y muestra el resultado
//             en pantalla. Es la parte en C de la practica de programacion
//             hibrida.

#include <stdio.h>              

// Funcion hecha en ensamblador usa la convencion STDCALL
int __stdcall Sumar(int primero, int segundo);

int main(void)
{
    // Numeros que se van a sumar
    int primero = 20;
    int segundo = 13;

    // Llamar a la funcion en ensamblador y guardar lo que regresa
    int resultado = Sumar(primero, segundo);

    // Mostrar el resultado en pantalla
    printf("Resultado: %d\n", resultado);

    // Esperar un Enter para que la ventana no se cierre de inmediato
    printf("Presiona Enter para salir...");
    getchar();

    return 0;
}
