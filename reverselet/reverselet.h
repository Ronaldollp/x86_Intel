// Guarda de inclusión: evita que esta cabecera se incluya más de una vez en la misma unidad de compilación y cause redeclaraciones.
#ifndef REVERSELET_H_ // Comprueba si la macro REVERSELET_H_ aún no está definida.
#define REVERSELET_H_ // Define REVERSELET_H_ para marcar que este fichero ya fue procesado.

// Declaración de la función en ensamblador x86 de 32 bits que invierte el orden de las letras en s y devuelve s.
char *reverselet(char *s); // Define nombre, argumento (cadena s) y tipo de retorno (char *) para el compilador C.

#endif // REVERSELET_H_ // Cierra el bloque condicional iniciado con #ifndef REVERSELET_H_.