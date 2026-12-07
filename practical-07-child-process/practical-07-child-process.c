/*
 * ============================================================================
 * Practical 7 : Write a C Program to Create a Child Process
 * Course      : Operating System (03010503PC05)
 * Compile     : gcc practical-07-child-process.c -o practical-07-child-process
 * Run         : ./practical-07-child-process
 *
 * NOTE: fork() is a POSIX (Linux / WSL) call. It does not exist on Windows,
 *       so compile and run this file in Linux, WSL or Docker.
 * ============================================================================
 */

#include <stdio.h>
#include <sys/types.h>
#include <unistd.h>

void forkexample()
{
    if (fork() == 0)
    {
        printf("Hello from Child!\n");
    }
    else
    {
        printf("Hello from Parent!\n");
    }
}

int main()
{
    forkexample();
    return 0;
}
