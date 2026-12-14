// Guarda de inclusión (include guard): evita que el contenido de esta cabecera se incluya más de una vez en la misma unidad de compilación, previniendo errores por redeclaración.
#ifndef REMOVERNG_H_ // Comprueba si la macro REMOVERNG_H_ aún no ha sido definida para entrar en la cabecera.
#define REMOVERNG_H_ // Define REMOVERNG_H_ para marcar que este fichero ya fue procesado.

// Declaración pública de la función en ensamblador x86 (32 bits) que elimina caracteres cuyo código ASCII esté en [a, b] y devuelve el puntero original s.
char *removerng(char *s, char a, char b); // Indica al compilador C el nombre, argumentos (cadena s y límites a, b) y tipo de retorno (char *) de la rutina externa.

#endif // REMOVERNG_H_ // Cierra el bloque condicional iniciado con #ifndef REMOVERNG_H_.