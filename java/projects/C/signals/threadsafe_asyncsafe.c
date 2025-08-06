#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <signal.h>
#include <unistd.h>
#include <pthread.h>
#include <time.h>

// Use `volatile sig_atomic_t` for async-signal safety
volatile sig_atomic_t signal_received = 0;

void signal_handler(int signal) {
  if (signal == SIGTERM || signal == SIGINT) {
    signal_received = 1;  // Only set flag, avoid unsafe operations
  }
}

void* signal_processing_thread(void* arg) {
  (void)arg;
  while (!signal_received) {
    printf("Handling signal safely in a separate thread!\n");
    struct timespec ts = {1,0};  // 100ms
    nanosleep(&ts, NULL);  // Sleep 100ms
  }
  return NULL;
}

int main() {
  struct sigaction sa;
  sa.sa_handler = signal_handler;
  sigemptyset(&sa.sa_mask);
  sa.sa_flags = 0;
  sigaction(SIGINT, &sa, NULL);
  sigaction(SIGTERM, &sa, NULL);

  pthread_t signal_thread;
  pthread_create(&signal_thread, NULL, signal_processing_thread, NULL);

  while (!signal_received) {  // Check for signal
    sleep(1);
    printf("Main program running... Press CTRL+C to exit\n");
  }
  
  printf("Signal received, exiting...\n");
  pthread_join(signal_thread, NULL);
  return 0;
}
