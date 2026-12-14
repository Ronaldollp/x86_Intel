#include <stdio.h>
#include <stdlib.h>
#include "removerng.h"

int main(int args, char* argv[]){
    if (args < 4){
        printf("Argument missing\n");
        return -1;
    }

    char a, b;
    sscanf(argv[2], "%c", &a);
    sscanf(argv[3], "%c", &b);

    removerng(argv[1], a, b);
    printf("%s\n", argv[1]);

    return 0;
}