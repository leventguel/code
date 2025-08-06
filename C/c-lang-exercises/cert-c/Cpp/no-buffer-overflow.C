#include <iostream>

int main(void)
{
  char buf[12]; /* remember last byte is for terminal null */
  
  std::cin.width(12);
  std::cin >> buf;
  std::cout << "echo: " << buf << '\n';
}
