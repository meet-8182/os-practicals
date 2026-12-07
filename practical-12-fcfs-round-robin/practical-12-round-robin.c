/*
 * ============================================================================
 * Practical 12 (b) : Implementation of Round Robin Scheduling Algorithm
 * Course           : Operating System (03010503PC05)
 * Compile          : gcc practical-12-round-robin.c -o practical-12-round-robin
 * Run              : ./practical-12-round-robin
 * Sample input     : 3
 *                    0 10
 *                    0 5
 *                    0 8
 *                    2
 * ============================================================================
 */

#include <stdio.h>

int main()
{
    int n, i, tq, time = 0, completed = 0;
    int at[10], bt[10], rt[10], ct[10], tat[10], wt[10];

    printf("Enter the number of processes: ");
    scanf("%d", &n);

    for (i = 0; i < n; i++)
    {
        printf("Enter arrival time and burst time for process %d: ", i + 1);
        scanf("%d%d", &at[i], &bt[i]);
        rt[i] = bt[i];
    }

    printf("Enter time quantum: ");
    scanf("%d", &tq);

    while (completed < n)
    {
        int executed = 0;

        for (i = 0; i < n; i++)
        {
            if (at[i] <= time && rt[i] > 0)
            {
                executed = 1;

                if (rt[i] > tq)
                {
                    time += tq;
                    rt[i] -= tq;
                }
                else
                {
                    time += rt[i];
                    rt[i] = 0;
                    ct[i] = time;
                    completed++;
                }
            }
        }

        if (executed == 0)
            time++;
    }

    float avg_tat = 0, avg_wt = 0;

    printf("\nProcess\tAT\tBT\tCT\tTAT\tWT\n");
    for (i = 0; i < n; i++)
    {
        tat[i] = ct[i] - at[i];
        wt[i] = tat[i] - bt[i];
        avg_tat += tat[i];
        avg_wt += wt[i];

        printf("P%d\t%d\t%d\t%d\t%d\t%d\n",
               i + 1, at[i], bt[i], ct[i], tat[i], wt[i]);
    }

    printf("\nAverage Turnaround Time = %.2f", avg_tat / n);
    printf("\nAverage Waiting Time = %.2f\n", avg_wt / n);

    return 0;
}
