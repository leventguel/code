#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef enum {
    TYPE_INT,
    TYPE_FLOAT,
    TYPE_STRING,
    TYPE_EMPLOYEE
} DataType;

typedef struct {
    char *name;
    float salary;
    char *job_title;
} Employee;

typedef struct {
    void *data;
    DataType type;
} GenericValue;

void print_value(GenericValue *value) {
    switch (value->type) {
        case TYPE_INT:
            printf("Integer: %d\n", *(int*)value->data);
            break;
        case TYPE_FLOAT:
            printf("Float: %.2f\n", *(float*)value->data);
            break;
        case TYPE_STRING:
            printf("String: %s\n", (char*)value->data);
            break;
        case TYPE_EMPLOYEE: {
            Employee *emp = (Employee*)value->data;
            printf("Employee: %s, Salary: %.2f, Job: %s\n", emp->name, emp->salary, emp->job_title);
            break;
        }
        default:
            printf("Unknown type\n");
    }
}

int main() {
    int num = 42;
    float pi = 3.1415;
    char *text = "Hello, C!";
    Employee emp = { "Alice", 75000.0, "Software Engineer" };

    GenericValue intVal = { &num, TYPE_INT };
    GenericValue floatVal = { &pi, TYPE_FLOAT };
    GenericValue stringVal = { text, TYPE_STRING };
    GenericValue employeeVal = { &emp, TYPE_EMPLOYEE };

    print_value(&intVal);
    print_value(&floatVal);
    print_value(&stringVal);
    print_value(&employeeVal);

    return 0;
}