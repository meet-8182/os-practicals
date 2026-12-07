/*
 * ============================================================================
 * Practical 11 : Write a Program for Process Creation Using C
 *                (Use of gcc compiler)
 * Course       : Operating System (03010503PC05)
 * Compile      : gcc practical-11-process-creation.c -o practical-11-process-creation
 * Run          : ./practical-11-process-creation
 *
 * NOTE: fork() and wait() are POSIX calls. Use Linux, WSL or Docker.
 * ============================================================================
 */

#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main(void)
{
    int pid = fork();

    if (pid == 0)
    {
        printf("Child process (pid=%d)\n", getpid());
    }
    else if (pid > 0)
    {
        int status;
        wait(&status);
        printf("Parent process (pid=%d)\n", getpid());
    }
    else
    {
        perror("fork");
    }

    return 0;
}
