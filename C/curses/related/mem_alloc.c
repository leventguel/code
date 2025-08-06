#include <stdio.h>
#include <stdlib.h>

// Function prototype
int* allocateArray(int size, int value);

int main() {
    int* array = NULL;
    int size, i, value;

    // Asking user for the size of the array and value to initialized with
    printf("Enter the size of the array: ");
    scanf("%d", &size);
    printf("Enter the value to initialize each element with: ");
    scanf("%d", &value);

    // Dynamically allocating memory and initializing the array
    array = allocateArray(size, value);

    // Checking if memory allocation was successful
    if (array == NULL) {
        printf("Memory allocation failed");
        return 1;
    }

    // Printing the content of the array
    printf("The array elements are: ");
    for(i = 0; i < size; i++) {
        printf("%d ", array[i]);
    }
    printf("\n");

    // Freeing the dynamically allocated memory
    free(array);
    
    return 0;
}

// Function to dynamically allocate memory and initialize the array
int* allocateArray(int size, int value) {
    int i;
    // Using malloc to dynamically allocate memory
    int* arr = malloc(size * sizeof(int));

    // Checking if memory allocation was successful
    if(arr == NULL) {
        return NULL;
    }

    // Initializing each element of the array with the value
    for (i = 0; i < size; i++) {
        arr[i] = value;
    }

    return arr;
}
