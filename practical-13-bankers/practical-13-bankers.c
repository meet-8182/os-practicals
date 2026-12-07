/*
 * ============================================================================
 * Practical 13 : Implementation of Banker's Algorithm
 * Course       : Operating System (03010503PC05)
 * Compile      : gcc practical-13-bankers.c -o practical-13-bankers
 * Run          : ./practical-13-bankers
 * Sample input : 5 3
 *                Max     : 7 5 3 | 3 2 2 | 9 0 2 | 2 2 2 | 4 3 3
 *                Alloc   : 0 1 0 | 2 0 0 | 3 0 2 | 2 1 1 | 0 0 2
 *                Available : 3 3 2
 * ============================================================================
 */

#include <stdio.h>

int main()
{
    int Max[10][10], need[10][10], alloc[10][10];
    int avail[10], completed[10] = {0};
    int p, r, i, j, count = 0;
    int safeSeq[10];

    printf("Enter the number of processes: ");
    scanf("%d", &p);
    printf("Enter the number of resources: ");
    scanf("%d", &r);

    printf("\nEnter the Max Matrix:\n");
    for (i = 0; i < p; i++)
    {
        printf("For process %d: ", i + 1);
        for (j = 0; j < r; j++)
            scanf("%d", &Max[i][j]);
    }

    printf("\nEnter the Allocation Matrix:\n");
    for (i = 0; i < p; i++)
    {
        printf("For process %d: ", i + 1);
        for (j = 0; j < r; j++)
            scanf("%d", &alloc[i][j]);
    }

    printf("\nEnter the Available Resources: ");
    for (i = 0; i < r; i++)
        scanf("%d", &avail[i]);

    /* Calculate Need Matrix */
    for (i = 0; i < p; i++)
        for (j = 0; j < r; j++)
            need[i][j] = Max[i][j] - alloc[i][j];

    printf("\nNeed Matrix:\n");
    for (i = 0; i < p; i++)
    {
        for (j = 0; j < r; j++)
            printf("%d ", need[i][j]);
        printf("\n");
    }

    /* Find Safe Sequence */
    while (count < p)
    {
        int found = 0;

        for (i = 0; i < p; i++)
        {
            if (completed[i] == 0)
            {
                for (j = 0; j < r; j++)
                {
                    if (need[i][j] > avail[j])
                        break;
                }

                if (j == r)
                {
                    for (j = 0; j < r; j++)
                        avail[j] += alloc[i][j];
                    safeSeq[count++] = i;
                    completed[i] = 1;
                    found = 1;
                }
            }
        }

        if (found == 0)
            break;
    }

    if (count == p)
    {
        printf("\nSystem is in a SAFE state.\n");
        printf("Safe Sequence: ");
        for (i = 0; i < p; i++)
            printf("P%d%s", safeSeq[i] + 1,
                   (i == p - 1) ? "\n" : " -> ");
    }
    else
    {
        printf("\nSystem is in an UNSAFE state.\n");
        printf("No safe sequence exists.\n");
    }

    return 0;
}
