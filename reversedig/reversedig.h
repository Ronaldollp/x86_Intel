// Guarda de inclusión: evita que esta cabecera se incluya más de una vez en la misma unidad de compilación y cause redeclaraciones.
#ifndef REVERSEDIG_H_ // Comprueba si la macro REVERSEDIG_H_ aún no está definida.
#define REVERSEDIG_H_ // Define REVERSEDIG_H_ para marcar que este fichero ya fue procesado.

// Declaración de la función en ensamblador x86 de 32 bits que invierte el orden de los dígitos en s y devuelve s.
char *reversedig(char *s); // Define nombre, argumento (cadena s) y tipo de retorno (char *) para el compilador C.

#endif // REVERSEDIG_H_ // Cierra el bloque condicional iniciado con #ifndef REVERSEDIG_H_.