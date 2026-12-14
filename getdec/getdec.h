// Guarda de inclusión: evita que esta cabecera se incluya más de una vez en la misma unidad de compilación y cause redeclaraciones.
#ifndef GETDEC_H_ // Comprueba si la macro GETDEC_H_ aún no está definida.
#define GETDEC_H_ // Define GETDEC_H_ para marcar que este fichero ya fue procesado.

// Declaración de la función en ensamblador x86 de 32 bits que escanea y devuelve el primer número decimal sin signo encontrado en s.
unsigned int getdec(char *s); // Define nombre, argumento (cadena s) y tipo de retorno (unsigned int) para el compilador C.

#endif // GETDEC_H_ // Cierra el bloque condicional iniciado con #ifndef GETDEC_H_.