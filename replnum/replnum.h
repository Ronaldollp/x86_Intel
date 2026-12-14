// Guarda de inclusión: evita que esta cabecera se incluya más de una vez en la misma unidad de compilación y cause redeclaraciones.
#ifndef REPLNUM_H_ // Comprueba si la macro REPLNUM_H_ aún no está definida.
#define REPLNUM_H_ // Define REPLNUM_H_ para marcar que este fichero ya fue procesado.

// Declaración de la función en ensamblador x86 de 32 bits que reemplaza cada secuencia de dígitos en s por el carácter c.
char *replnum(char *s, char c); // Define nombre, parámetros (cadena s y carácter reemplazo c) y tipo de retorno (char *) para C.

#endif // REPLNUM_H_ // Cierra el bloque condicional iniciado con #ifndef REPLNUM_H_.