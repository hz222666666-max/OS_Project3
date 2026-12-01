#include <stdio.h>

int main() {
    char name[50];

    printf("Enter your name: ");
    scanf("%49s", name);

    printf("========================\n");
    printf("Hello, %s\n", name);
    printf("C program is running successfully!\n");
    printf("========================\n");

    return 0;
}
