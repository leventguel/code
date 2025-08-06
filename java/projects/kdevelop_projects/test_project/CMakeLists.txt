cmake_minimum_required(VERSION 3.0)

project(test_project LANGUAGES C)

add_executable(test_project main.c)

install(TARGETS test_project RUNTIME DESTINATION bin)
