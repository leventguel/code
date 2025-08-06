#include <iostream>
#include <string>

using namespace std;

int main(void)
{
  string str;
  
  cin >> str;
  cout << "str 1: " << str << '\n';

  string::iterator i;
  for(i = str.begin(); i != str.end(); i++)
    {
      cout << *i;
    }
  cout << '\n';
}
