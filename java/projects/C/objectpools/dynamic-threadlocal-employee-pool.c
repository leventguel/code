#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>
#include <inttypes.h>


#define INITIAL_POOL_SIZE 2

typedef struct {
  char *name;
  float salary;
  char *job_title;
} Employee;

// **Thread-local dynamic pool**
__thread Employee **tls_pool = NULL;
__thread int *available = NULL;
__thread int pool_size = INITIAL_POOL_SIZE;

// Initialize a thread-local pool
void init_tls_pool() {
  tls_pool = (Employee**)malloc(pool_size * sizeof(Employee*));
  available = (int*)malloc(pool_size * sizeof(int));

  for (int i = 0; i < pool_size; i++) {
    tls_pool[i] = NULL;
    available[i] = 1; // Mark all slots as available
  }
}

// Expand thread-local pool dynamically
void expand_tls_pool() {
  int new_size = pool_size * 2;
  printf("Thread %" PRIuPTR " expanding pool to %d slots...\n", (uintptr_t) pthread_self(), new_size);

  Employee **new_pool = (Employee**)malloc(new_size * sizeof(Employee*));
  int *new_available = (int*)malloc(new_size * sizeof(int));

  for (int i = 0; i < pool_size; i++) {
    new_pool[i] = tls_pool[i];
    new_available[i] = available[i];
  }

  for (int i = pool_size; i < new_size; i++) {
    new_pool[i] = NULL;
    new_available[i] = 1;
  }

  free(tls_pool);
  free(available);

  tls_pool = new_pool;
  available = new_available;
  pool_size = new_size;
}

// Allocate an employee from the thread-local pool
Employee* allocate_tls_employee() {
  for (int i = 0; i < pool_size; i++) {
    if (available[i]) {
      available[i] = 0;
      tls_pool[i] = (Employee*)malloc(sizeof(Employee));
      return tls_pool[i];
    }
  }

  expand_tls_pool(); // Expand and retry allocation
  return allocate_tls_employee();
}

// Release an employee back to the thread-local pool
void release_tls_employee(Employee *emp) {
  for (int i = 0; i < pool_size; i++) {
    if (tls_pool[i] == emp) {
      free(tls_pool[i]);
      tls_pool[i] = NULL;
      available[i] = 1;
      return;
    }
  }
}

// Cleanup the thread-local pool before exiting
void cleanup_tls_pool() {
  for (int i = 0; i < pool_size; i++) {
    if (tls_pool[i]) {
      free(tls_pool[i]);
      tls_pool[i] = NULL;
    }
  }

  free(tls_pool);
  free(available);
}

// Thread function using dynamic TLS pool
void* thread_function(void *arg) {
  (void) arg;
  init_tls_pool(); // Initialize thread-local pool

  for (int i = 0; i < 5; i++) { // Allocating more than initial size
    Employee *emp = allocate_tls_employee();
    if (emp) {
      emp->name = "TLS Employee";
      emp->salary = 80000.0 + (i * 1000);
      emp->job_title = "Thread Worker";
      printf("Thread %" PRIuPTR " allocated: %s, Salary: %.2f\n", (uintptr_t) pthread_self(), emp->name, emp->salary);
    }
  }

  cleanup_tls_pool(); // Cleanup before thread exit
  return NULL;
}

int main() {
  pthread_t threads[3];

  for (int i = 0; i < 3; i++) {
    pthread_create(&threads[i], NULL, thread_function, NULL);
  }

  for (int i = 0; i < 3; i++) {
    pthread_join(threads[i], NULL);
  }

  return 0;
}