#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>

#define POOL_SIZE 5

typedef struct GameEntity {
    int health;
    int damage;
    int deleted; // Track deletion status
} GameEntity;

pthread_mutex_t poolMutex = PTHREAD_MUTEX_INITIALIZER;
void* memoryPool[POOL_SIZE];
int poolIndex = 0;

void initPool() {
    for (int i = 0; i < POOL_SIZE; i++) {
        memoryPool[i] = malloc(sizeof(GameEntity));
    }
}

void* allocate() {
    pthread_mutex_lock(&poolMutex);
    void* ptr = (poolIndex < POOL_SIZE) ? memoryPool[poolIndex++] : malloc(sizeof(GameEntity));
    pthread_mutex_unlock(&poolMutex);
    return ptr;
}

void deallocate(void* ptr) {
    pthread_mutex_lock(&poolMutex);
    if (poolIndex > 0) memoryPool[--poolIndex] = ptr;
    pthread_mutex_unlock(&poolMutex);
}

void* threadTask(void* arg) {
    int id = *((int*)arg);
    GameEntity* e = (GameEntity*)allocate();
    e->health = 100 + id;
    e->damage = 50 + id;
    printf("Thread %d: Health = %d, Damage = %d\n", id, e->health, e->damage);
    deallocate(e);
    return NULL;
}

int main() {
    initPool(); // Initialization
    pthread_t t1, t2, t3;
    int id1 = 1, id2 = 2, id3 = 3;

    pthread_create(&t1, NULL, threadTask, &id1);
    pthread_create(&t2, NULL, threadTask, &id2);
    pthread_create(&t3, NULL, threadTask, &id3);

    pthread_join(t1, NULL);
    pthread_join(t2, NULL);
    pthread_join(t3, NULL);

    return 0;
}