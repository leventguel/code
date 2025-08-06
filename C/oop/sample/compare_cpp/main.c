#include <iostream>

struct array
{
  int *data;
  size_t size;

  // ctor
  array(int capacity)
  {
    data = new int[capacity];
  }

  // dtor
  ~array()
  {
    delete[] data;
  }

  // setter method
  void Set(size_t index, int value)
  {
    data[index] = value;
  }

  // getter method
  int Get(size_t index)
  {
    return data[index];
  }
};

int main()
{
  array *test = new array(10);

  // set values
  for(int i=0; i < 10; i++)
    {
      test->Set(i,i);
    }

  // get values
  for(int i=0; i < 10; i++)
  {
    std::cout << test->Get(i) << std::endl;
  }

  // call dtor
  delete test;

  return 0;
}
