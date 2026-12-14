// Guarda de inclusión: evita que esta cabecera se incluya más de una vez en la misma unidad de compilación y cause redeclaraciones.
#ifndef CAPWORDS_H_ // Comprueba si la macro CAPWORDS_H_ aún no está definida.
#define CAPWORDS_H_ // Define CAPWORDS_H_ para marcar que este fichero ya fue procesado.

// Declaración de la función en ensamblador x86 de 32 bits que capitaliza el primer carácter de cada palabra en s y devuelve s.
char *capwords(char *s); // Define nombre, argumento (cadena s) y tipo de retorno (char *) para el compilador C.

#endif // CAPWORDS_H_ // Cierra el bloque condicional iniciado con #ifndef CAPWORDS_H_.