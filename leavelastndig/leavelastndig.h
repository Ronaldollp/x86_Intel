// Guarda de inclusión: evita que esta cabecera se incluya más de una vez en la misma unidad de compilación y cause redeclaraciones.
#ifndef LEAVELASTNDIG_H_ // Comprueba si la macro LEAVELASTNDIG_H_ aún no está definida.
#define LEAVELASTNDIG_H_ // Define LEAVELASTNDIG_H_ para marcar que este fichero ya fue procesado.

// Declaración de la función en ensamblador x86 de 32 bits que conserva solo los últimos n dígitos de s y devuelve el puntero original s.
char *leavelastndig(char *s, int n); // Define nombre, parámetros (cadena s y entero n) y tipo de retorno (char *) para C.

#endif // LEAVELASTNDIG_H_ // Cierra el bloque condicional iniciado con #ifndef LEAVELASTNDIG_H_.