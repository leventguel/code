#include <stdio.h>
#include <stdlib.h>
#include <stdatomic.h>
#include <pthread.h>

#define INITIAL_POOL_SIZE 5

typedef struct {
    char *name;
    float salary;
    char *job_title;
} Employee;

// Object pool structure (Lock-free using atomics)
typedef struct {
    Employee **employees;
    atomic_int *available; // Atomic flags instead of mutex
    int size;
} EmployeePool;

// Initialize the lock-free pool
void init_pool(EmployeePool *pool, int initial_size) {
    pool->size = initial_size;
    pool->employees = (Employee**)malloc(initial_size * sizeof(Employee*));
    pool->available = (atomic_int*)malloc(initial_size * sizeof(atomic_int));

    for (int i = 0; i < initial_size; i++) {
        pool->employees[i] = NULL;
        atomic_store(&pool->available[i], 1); // Atomically set all slots to available
    }
}

// Allocate an employee using CAS (lock-free)
Employee* allocate_employee(EmployeePool *pool) {
    for (int i = 0; i < pool->size; i++) {
        int expected = 1;
        if (atomic_compare_exchange_strong(&pool->available[i], &expected, 0)) {
            pool->employees[i] = (Employee*)malloc(sizeof(Employee));
            return pool->employees[i];
        }
    }
    return NULL; // No available slots
}

// Release an employee using CAS (lock-free)
void release_employee(EmployeePool *pool, Employee *emp) {
    for (int i = 0; i < pool->size; i++) {
        if (pool->employees[i] == emp) {
            free(pool->employees[i]);
            pool->employees[i] = NULL;
            atomic_store(&pool->available[i], 1); // Atomically mark as available
            return;
        }
    }
}

// Cleanup the pool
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

void* thread_function(void *arg) {
    EmployeePool *pool = (EmployeePool*)arg;
    Employee *emp = allocate_employee(pool);

    if (emp) {
        emp->name = "Thread Employee";
        emp->salary = 75000.0;
        emp->job_title = "Lock-Free Worker";
        printf("Allocated in thread: %s, Salary %.2f\n", emp->name, emp->salary);
        release_employee(pool, emp);
    }

    return NULL;
}

int main() {
    EmployeePool pool;
    init_pool(&pool, INITIAL_POOL_SIZE);

    pthread_t threads[5];

    for (int i = 0; i < 5; i++) {
        pthread_create(&threads[i], NULL, thread_function, &pool);
    }

    for (int i = 0; i < 5; i++) {
        pthread_join(threads[i], NULL);
    }

    cleanup_pool(&pool);
    return 0;
}