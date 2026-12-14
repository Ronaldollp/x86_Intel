// Guarda de inclusión: impide que esta cabecera se incluya más de una vez en la misma unidad de compilación y provoque redeclaraciones.
#ifndef REMNTH_H_ // Verifica si REMNTH_H_ no ha sido definida todavía.
#define REMNTH_H_ // Define REMNTH_H_ para marcar que la cabecera ya fue incluida.

// Declaración de la función en ensamblador x86 de 32 bits que elimina cada n-ésimo carácter de s y devuelve el puntero original s.
char *remnth(char *s, int n); // Especifica nombre, parámetros (cadena s y entero n) y tipo de retorno (char *) para el compilador C.

#endif // REMNTH_H_ // Cierra el bloque condicional iniciado con #ifndef REMNTH_H_.