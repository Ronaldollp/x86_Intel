// Guarda de inclusión: evita que esta cabecera se incluya más de una vez en la misma unidad de compilación y cause redeclaraciones.
#ifndef REMLASTNUM_H_ // Comprueba si la macro REMLASTNUM_H_ aún no está definida.
#define REMLASTNUM_H_ // Define REMLASTNUM_H_ para marcar que este fichero ya fue procesado.

// Declaración de la función en ensamblador x86 de 32 bits que elimina la última secuencia de dígitos de s in-place y devuelve s.
char *remlastnum(char *s); // Define nombre, argumento (cadena s) y tipo de retorno (char *) para el compilador C.

#endif // REMLASTNUM_H_ // Cierra el bloque condicional iniciado con #ifndef REMLASTNUM_H_.