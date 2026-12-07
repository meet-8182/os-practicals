/*
 * ============================================================================
 * Practical 12 (a) : Implementation of FCFS Scheduling Algorithm
 * Course           : Operating System (03010503PC05)
 * Compile          : gcc practical-12-fcfs.c -o practical-12-fcfs
 * Run              : ./practical-12-fcfs
 * Sample input     : 3
 *                    0 5
 *                    1 3
 *                    2 8
 * ============================================================================
 */

#include <stdio.h>

int main()
{
    int n, i;
    int at[10], bt[10], ct[10], tat[10], wt[10];
    float avg_tat = 0, avg_wt = 0;

    printf("Enter the number of processes: ");
    scanf("%d", &n);

    for (i = 0; i < n; i++)
    {
        printf("Enter arrival time and burst time for process %d: ", i + 1);
        scanf("%d%d", &at[i], &bt[i]);
    }

    for (i = 0; i < n; i++)
    {
        if (i == 0)
            ct[i] = at[i] + bt[i];
        else
        {
            if (ct[i - 1] < at[i])
                ct[i] = at[i] + bt[i];
            else
                ct[i] = ct[i - 1] + bt[i];
        }

        tat[i] = ct[i] - at[i];
        wt[i] = tat[i] - bt[i];
        avg_tat += tat[i];
        avg_wt += wt[i];
    }

    printf("\nProcess\tAT\tBT\tCT\tTAT\tWT\n");
    for (i = 0; i < n; i++)
    {
        printf("P%d\t%d\t%d\t%d\t%d\t%d\n",
               i + 1, at[i], bt[i], ct[i], tat[i], wt[i]);
    }

    printf("\nAverage Turnaround Time = %.2f", avg_tat / n);
    printf("\nAverage Waiting Time = %.2f\n", avg_wt / n);

    return 0;
}
