#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>

#define POOL_SIZE 5

// GameEntity structure
typedef struct GameEntity {
    int health;
    int damage;
    int deleted; // Track deletion status
} GameEntity;

// EntityPool structure
typedef struct EntityPool {
    void* freeList[POOL_SIZE];
    int poolIndex;
    pthread_mutex_t poolMutex;
} EntityPool;

// Tentative definition of a global pool
EntityPool entityPool;

void initPool(EntityPool* pool) {
    pthread_mutex_init(&pool->poolMutex, NULL);
    pool->poolIndex = 0;

    for (int i = 0; i < POOL_SIZE; i++) {
        pool->freeList[i] = malloc(sizeof(GameEntity));
    }
}

void* allocate(EntityPool* pool) {
    pthread_mutex_lock(&pool->poolMutex);
    void* ptr = (pool->poolIndex < POOL_SIZE) ? pool->freeList[pool->poolIndex++] : malloc(sizeof(GameEntity));
    pthread_mutex_unlock(&pool->poolMutex);
    return ptr;
}

void deallocate(EntityPool* pool, void* ptr) {
    pthread_mutex_lock(&pool->poolMutex);
    if (pool->poolIndex > 0) {
        pool->freeList[--pool->poolIndex] = ptr;
    }
    pthread_mutex_unlock(&pool->poolMutex);
}

void* threadTask(void* arg) {
    int id = *((int*)arg);
    GameEntity* e = (GameEntity*)allocate(&entityPool);
    e->health = 100 + id;
    e->damage = 50 + id;
    printf("Thread %d: Health = %d, Damage = %d\n", id, e->health, e->damage);
    deallocate(&entityPool, e);
    return NULL;
}

int main() {
    initPool(&entityPool); // Initialization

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