// main.cpp
#include <iostream>
#include "c_library.h"

int main() {
    std::string name = "Levent";
    
    // Call C function from C++ code
    say_hello(name.c_str());

    std::cout << "Now back to C++!" << std::endl;
    return 0;
}