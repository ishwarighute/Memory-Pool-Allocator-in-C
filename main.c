#include <stdio.h>
#include "utils.h"

int main()
{
    printf("=================================\n");
    printf("     MULTI-FILE C PROJECT\n");
    printf("=================================\n");

    display_message();

    int a = 10;
    int b = 20;

    int result = add_numbers(a, b);

    printf("\nFirst Number  : %d", a);
    printf("\nSecond Number : %d", b);
    printf("\nAddition      : %d\n", result);

    printf("\nProgram executed successfully!\n");

    return 0;
}