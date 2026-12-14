// Guarda de inclusión: impide que esta cabecera se incluya más de una vez en la misma unidad de compilación y cause redeclaraciones.
#ifndef REMREP_H_ // Comprueba si la macro REMREP_H_ aún no está definida.
#define REMREP_H_ // Define REMREP_H_ para marcar que este fichero ya fue procesado.

// Declaración de la función en ensamblador x86 de 32 bits que elimina repeticiones consecutivas de caracteres in-place y devuelve s.
char *remrep(char *s); // Define nombre, argumento (cadena s) y tipo de retorno (char *) para el compilador C.

#endif // REMREP_H_ // Cierra el bloque condicional iniciado con #ifndef REMREP_H_.