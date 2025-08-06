#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>

#define INITIAL_POOL_SIZE 5

typedef struct {
    char *name;
    float salary;
    char *job_title;
} Employee;

// Object pool structure
typedef struct {
    Employee **employees;
    int *available;
    int size;
    pthread_mutex_t lock; // Mutex for thread safety
} EmployeePool;

// Initialize the object pool
void init_pool(EmployeePool *pool, int initial_size) {
    pool->size = initial_size;
    pool->employees = (Employee**)malloc(initial_size * sizeof(Employee*));
    pool->available = (int*)malloc(initial_size * sizeof(int));
    pthread_mutex_init(&pool->lock, NULL);

    for (int i = 0; i < initial_size; i++) {
        pool->employees[i] = NULL;
        pool->available[i] = 1;
    }
}

// Expand the pool dynamically
void expand_pool(EmployeePool *pool) {
    pthread_mutex_lock(&pool->lock); // Lock before expanding
    int new_size = pool->size * 2;
    printf("Expanding pool to %d slots...\n", new_size);

    Employee **new_employees = (Employee**)malloc(new_size * sizeof(Employee*));
    int *new_available = (int*)malloc(new_size * sizeof(int));

    for (int i = 0; i < pool->size; i++) {
        new_employees[i] = pool->employees[i];
        new_available[i] = pool->available[i];
    }

    for (int i = pool->size; i < new_size; i++) {
        new_employees[i] = NULL;
        new_available[i] = 1;
    }

    free(pool->employees);
    free(pool->available);

    pool->employees = new_employees;
    pool->available = new_available;
    pool->size = new_size;
    pthread_mutex_unlock(&pool->lock);
}

// Allocate an employee from the pool (Thread-safe)
Employee* allocate_employee(EmployeePool *pool) {
    pthread_mutex_lock(&pool->lock);

    for (int i = 0; i < pool->size; i++) {
        if (pool->available[i]) {
            pool->available[i] = 0;
            pool->employees[i] = (Employee*)malloc(sizeof(Employee));
            pthread_mutex_unlock(&pool->lock);
            return pool->employees[i];
        }
    }

    expand_pool(pool); // Expand pool if full
    pthread_mutex_unlock(&pool->lock);
    return allocate_employee(pool); // Retry allocation
}

// Release an employee back to the pool (Thread-safe)
void release_employee(EmployeePool *pool, Employee *emp) {
    pthread_mutex_lock(&pool->lock);

    for (int i = 0; i < pool->size; i++) {
        if (pool->employees[i] == emp) {
            free(pool->employees[i]);
            pool->employees[i] = NULL;
            pool->available[i] = 1;
            pthread_mutex_unlock(&pool->lock);
            return;
        }
    }

    pthread_mutex_unlock(&pool->lock);
}

// Cleanup the pool
void cleanup_pool(EmployeePool *pool) {
    pthread_mutex_lock(&pool->lock);

    for (int i = 0; i < pool->size; i++) {
        if (pool->employees[i]) {
            free(pool->employees[i]);
            pool->employees[i] = NULL;
        }
    }
    free(pool->employees);
    free(pool->available);
    pthread_mutex_destroy(&pool->lock);

    pthread_mutex_unlock(&pool->lock);
}

// Multithreaded test function
void* thread_function(void *arg) {
    EmployeePool *pool = (EmployeePool*)arg;
    Employee *emp = allocate_employee(pool);

    if (emp) {
        emp->name = "Threaded Employee";
        emp->salary = 70000.0;
        emp->job_title = "Multithreaded Worker";
        printf("Allocated in thread: %s, Salary %.2f\n", emp->name, emp->salary);
        release_employee(pool, emp);
    }

    return NULL;
}

int main() {
    EmployeePool pool;
    init_pool(&pool, INITIAL_POOL_SIZE);

    pthread_t threads[5];

    // Launch multiple threads allocating employees
    for (int i = 0; i < 5; i++) {
        pthread_create(&threads[i], NULL, thread_function, &pool);
    }

    // Wait for threads to finish
    for (int i = 0; i < 5; i++) {
        pthread_join(threads[i], NULL);
    }

    cleanup_pool(&pool);
    return 0;
}