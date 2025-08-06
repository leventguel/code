#pragma once
#include <atomic>
#include <new>
#include <iostream>

template<typename T, int LocalCacheSize = 64, bool Debug = false>
class LockFreePool {
private:
    struct FreeNode {
        FreeNode* next;
    };

    std::atomic<FreeNode*> globalFreeList{nullptr};
    std::atomic<size_t> totalAllocated{0};

    struct ThreadCache {
        FreeNode* localList = nullptr;
        int localCount = 0;
    };

    static thread_local ThreadCache cache;

    void debugPrint(const char* msg) {
        if constexpr (Debug) std::cout << "[LockFreePool] " << msg << "\n";
    }

public:
    LockFreePool() = default;

    void* allocate() {
        if (cache.localList) {
            FreeNode* node = cache.localList;
            cache.localList = node->next;
            --cache.localCount;
            return reinterpret_cast<void*>(node);
        }
        refillLocalCache();
        return allocate(); // Recurse once
    }

    void deallocate(void* ptr) {
        if (!ptr) return;
        FreeNode* node = reinterpret_cast<FreeNode*>(ptr);
        node->next = cache.localList;
        cache.localList = node;
        ++cache.localCount;

        if (cache.localCount >= LocalCacheSize)
            flushLocalCache();
    }

    void cleanup() {
        FreeNode* node = globalFreeList.exchange(nullptr);
        while (node) {
            FreeNode* next = node->next;
            ::operator delete(node);
            node = next;
        }
        cache.localList = nullptr;
        cache.localCount = 0;
    }

    size_t getTotalAllocated() const {
        return totalAllocated.load();
    }

private:
    void refillLocalCache() {
        for (int i = 0; i < LocalCacheSize / 2; ++i) {
            FreeNode* node = popGlobal();
            if (!node) {
                node = reinterpret_cast<FreeNode*>(::operator new(sizeof(T)));
                totalAllocated.fetch_add(1, std::memory_order_relaxed);
                debugPrint("Allocated new block");
            }
            node->next = cache.localList;
            cache.localList = node;
            ++cache.localCount;
        }
    }

    void flushLocalCache() {
        while (cache.localList) {
            FreeNode* node = cache.localList;
            cache.localList = node->next;
            pushGlobal(node);
        }
        cache.localCount = 0;
        debugPrint("Flushed local cache to global pool");
    }

    void pushGlobal(FreeNode* node) {
        FreeNode* head = globalFreeList.load(std::memory_order_relaxed);
        do {
            node->next = head;
        } while (!globalFreeList.compare_exchange_weak(head, node, std::memory_order_release, std::memory_order_relaxed));
    }

    FreeNode* popGlobal() {
        FreeNode* head = globalFreeList.load(std::memory_order_acquire);
        while (head) {
            FreeNode* next = head->next;
            if (globalFreeList.compare_exchange_weak(head, next, std::memory_order_acq_rel)) {
                return head;
            }
        }
        return nullptr;
    }
};

template<typename T, int LocalCacheSize, bool Debug>
thread_local typename LockFreePool<T, LocalCacheSize, Debug>::ThreadCache
    LockFreePool<T, LocalCacheSize, Debug>::cache;
