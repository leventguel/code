#!/usr/bin/bash
gcc -std=c2x -Wall -Wextra -pedantic -pthread -O0 -o threadsafe-objectpool threadsafe_objectpool.c -lpthread 2>&1 >> build.log
gcc -std=c2x -Wall -Wextra -pedantic -pthread -O0 -o threadsafe-objectpool2 threadsafe_objectpool2.c -lpthread 2>&1 >> build.log
