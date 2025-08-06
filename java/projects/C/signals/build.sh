#!/usr/bin/bash
gcc -std=c2x -Wall -Wextra -pedantic -pthread -O0 -o threadsafe-asyncsafe threadsafe_asyncsafe.c -lpthread 2>&1 >> build.log
