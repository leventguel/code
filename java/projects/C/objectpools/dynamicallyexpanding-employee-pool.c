#include <stdio.h>
#include <stdlib.h>

#define INITIAL_POOL_SIZE 5

typedef struct {
    char *name;
    float salary;
    char *job_title;
} Employee;

// Object pool structure
typedef struct {
    Employee **employees; // Pointer array
    int *available;       // Availability flags
    int size;             // Current pool size
} EmployeePool;

// Initialize the object pool with a given size
void init_pool(EmployeePool *pool, int initial_size) {
    pool->size = initial_size;
    pool->employees = (Employee**)malloc(initial_size * sizeof(Employee*));
    pool->available = (int*)malloc(initial_size * sizeof(int));
    
    for (int i = 0; i < initial_size; i++) {
        pool->employees[i] = NULL;
        pool->available[i] = 1;
    }
}

// Expand the pool dynamically
void expand_pool(EmployeePool *pool) {
    int new_size = pool->size * 2; // Double the size
    printf("Expanding pool to %d slots...\n", new_size);

    Employee **new_employees = (Employee**)malloc(new_size * sizeof(Employee*));
    int *new_available = (int*)malloc(new_size * sizeof(int));

    // Copy existing data
    for (int i = 0; i < pool->size; i++) {
        new_employees[i] = pool->employees[i];
        new_available[i] = pool->available[i];
    }

    // Initialize new slots
    for (int i = pool->size; i < new_size; i++) {
        new_employees[i] = NULL;
        new_available[i] = 1;
    }

    // Free old pool memory
    free(pool->employees);
    free(pool->available);

    // Assign new memory
    pool->employees = new_employees;
    pool->available = new_available;
    pool->size = new_size;
}

// Allocate an employee from the pool
Employee* allocate_employee(EmployeePool *pool) {
    for (int i = 0; i < pool->size; i++) {
        if (pool->available[i]) {
            pool->available[i] = 0;
            pool->employees[i] = (Employee*)malloc(sizeof(Employee));
            return pool->employees[i];
        }
    }

    expand_pool(pool); // Expand and retry allocation
    return allocate_employee(pool);
}

// Release an employee back to the pool
void release_employee(EmployeePool *pool, Employee *emp) {
    for (int i = 0; i < pool->size; i++) {
        if (pool->employees[i] == emp) {
            free(pool->employees[i]);
            pool->employees[i] = NULL;
            pool->available[i] = 1;
            return;
        }
    }
}

// Cleanup the pool completely
void cleanup_pool(EmployeePool *pool) {
    for (int i = 0; i < pool->size; i++) {
        if (pool->employees[i]) {
            free(pool->employees[i]);
            pool->employees[i] = NULL;
        }
    }
    free(pool->employees);
    free(pool->available);
}

int main() {
    EmployeePool pool;
    init_pool(&pool, INITIAL_POOL_SIZE);

    // Allocate more than initial size to trigger expansion
    for (int i = 0; i < 8; i++) {
        Employee *emp = allocate_employee(&pool);
        if (emp) {
            emp->name = "Employee";
            emp->salary = 50000.0 + (i * 1000);
            emp->job_title = "Worker";
            printf("Allocated Employee %d: Salary %.2f\n", i + 1, emp->salary);
        }
    }

    cleanup_pool(&pool);
    return 0;
}