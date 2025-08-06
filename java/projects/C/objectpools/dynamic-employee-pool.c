#include <stdio.h>
#include <stdlib.h>

#define POOL_SIZE 5

typedef struct {
    char *name;
    float salary;
    char *job_title;
} Employee;

// Object pool structure
typedef struct {
    Employee *employees[POOL_SIZE]; // Pointers to dynamically allocated employees
    int available[POOL_SIZE];       // 1 means available, 0 means allocated
} EmployeePool;

// Initialize the object pool
void init_pool(EmployeePool *pool) {
    for (int i = 0; i < POOL_SIZE; i++) {
        pool->employees[i] = NULL; // No employees allocated yet
        pool->available[i] = 1;     // All slots are available
    }
}

// Allocate an employee from the pool
Employee* allocate_employee(EmployeePool *pool) {
    for (int i = 0; i < POOL_SIZE; i++) {
        if (pool->available[i]) {
            pool->available[i] = 0; // Mark as allocated
            pool->employees[i] = (Employee*)malloc(sizeof(Employee)); // Allocate memory
            return pool->employees[i]; // Return allocated object
        }
    }
    return NULL; // Pool exhausted
}

// Release an employee back to the pool
void release_employee(EmployeePool *pool, Employee *emp) {
    for (int i = 0; i < POOL_SIZE; i++) {
        if (pool->employees[i] == emp) {
            free(pool->employees[i]); // Free memory
            pool->employees[i] = NULL;
            pool->available[i] = 1; // Mark as available again
            return;
        }
    }
}

// Cleanup the entire pool
void cleanup_pool(EmployeePool *pool) {
    for (int i = 0; i < POOL_SIZE; i++) {
        if (pool->employees[i]) {
            free(pool->employees[i]); // Free allocated memory
            pool->employees[i] = NULL;
        }
    }
}

int main() {
    EmployeePool pool;
    init_pool(&pool);

    Employee *emp1 = allocate_employee(&pool);
    Employee *emp2 = allocate_employee(&pool);

    if (emp1) {
        emp1->name = "Alice";
        emp1->salary = 75000.0;
        emp1->job_title = "Software Engineer";
        printf("Allocated Employee: %s, Salary: %.2f, Job: %s\n", emp1->name, emp1->salary, emp1->job_title);
    }

    if (emp2) {
        emp2->name = "Bob";
        emp2->salary = 62000.0;
        emp2->job_title = "Designer";
        printf("Allocated Employee: %s, Salary: %.2f, Job: %s\n", emp2->name, emp2->salary, emp2->job_title);
    }

    // Release an employee object back to the pool
    release_employee(&pool, emp1);

    Employee *emp3 = allocate_employee(&pool); // This can reuse emp1's slot!
    if (emp3) {
        emp3->name = "Charlie";
        emp3->salary = 58000.0;
        emp3->job_title = "Data Analyst";
        printf("Reused Employee Slot: %s, Salary: %.2f, Job: %s\n", emp3->name, emp3->salary, emp3->job_title);
    }

    // Clean up entire pool before exiting
    cleanup_pool(&pool);

    return 0;
}