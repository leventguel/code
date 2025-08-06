#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>

#define POOL_SIZE 3

typedef struct {
  char *name;
  float salary;
  char *job_title;
} Employee;

// **Thread-local object pool**
__thread Employee *thread_pool[POOL_SIZE];
__thread int available[POOL_SIZE];

// Initialize thread-local pool
void init_tls_pool() {
  for (int i = 0; i < POOL_SIZE; i++) {
    thread_pool[i] = NULL;
    available[i] = 1; // Mark all slots as available
  }
}

// Allocate an employee from the thread-local pool
Employee* allocate_tls_employee() {
  for (int i = 0; i < POOL_SIZE; i++) {
    if (available[i]) {
      available[i] = 0;
      thread_pool[i] = (Employee*)malloc(sizeof(Employee));
      return thread_pool[i];
    }
  }
  return NULL; // No available slots
}

// Release an employee back to the thread-local pool
void release_tls_employee(Employee *emp) {
  for (int i = 0; i < POOL_SIZE; i++) {
    if (thread_pool[i] == emp) {
      free(thread_pool[i]);
      thread_pool[i] = NULL;
      available[i] = 1; // Mark as available again
      return;
    }
  }
}

// Cleanup thread-local pool before exiting
void cleanup_tls_pool() {
  for (int i = 0; i < POOL_SIZE; i++) {
    if (thread_pool[i]) {
      free(thread_pool[i]);
      thread_pool[i] = NULL;
    }
  }
}

// Thread function using TLS
void* thread_function(void *arg) {
  (void) arg;
  init_tls_pool(); // Initialize the TLS pool in each thread
  
  Employee *emp = allocate_tls_employee();
  if (emp) {
    emp->name = "TLS Employee";
    emp->salary = 80000.0;
    emp->job_title = "Thread-Safe Worker";
    printf("Allocated in thread: %s, Salary: %.2f\n", emp->name, emp->salary);
    release_tls_employee(emp);
  }

  cleanup_tls_pool(); // Cleanup before thread exit
  return NULL;
}

int main() {
  pthread_t threads[5];

  for (int i = 0; i < 5; i++) {
    pthread_create(&threads[i], NULL, thread_function, NULL);
  }

  for (int i = 0; i < 5; i++) {
    pthread_join(threads[i], NULL);
  }

  return 0;
}