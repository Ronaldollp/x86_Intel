// Guarda de inclusión: evita que esta cabecera se incluya más de una vez en la misma unidad de compilación y cause redeclaraciones.
#ifndef GETHEX_H_ // Comprueba si la macro GETHEX_H_ aún no está definida.
#define GETHEX_H_ // Define GETHEX_H_ para marcar que este fichero ya fue procesado.

// Declaración de la función en ensamblador x86 de 32 bits que escanea y devuelve el primer número hexadecimal sin signo encontrado en s.
unsigned int gethex(char *s); // Define nombre, argumento (cadena s) y tipo de retorno (unsigned int) para el compilador C.

#endif // GETHEX_H_ // Cierra el bloque condicional iniciado con #ifndef GETHEX_H_.