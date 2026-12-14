// Guarda de inclusión: evita que esta cabecera se incluya más de una vez en la misma unidad de compilación y cause redeclaraciones.
#ifndef REVERSEPAIRS_H_ // Comprueba si la macro REVERSEPAIRS_H_ aún no está definida.
#define REVERSEPAIRS_H_ // Define REVERSEPAIRS_H_ para marcar que este fichero ya fue procesado.

// Declaración de la función en ensamblador x86 de 32 bits que intercambia caracteres adyacentes por pares en s y devuelve s.
char *reversepairs(char *s); // Define nombre, argumento (cadena s) y tipo de retorno (char *) para el compilador C.

#endif // REVERSEPAIRS_H_ // Cierra el bloque condicional iniciado con #ifndef REVERSEPAIRS_H_.