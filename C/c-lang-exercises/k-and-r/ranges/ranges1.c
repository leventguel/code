#include <stdio.h>
#include <math.h> // for pow and powl functions

/*
  Exercise 2-1. Write a program to determine the ranges of char, short, int, and long variables, both signed and unsigned, by printing appropriate
  values from standard headers and by direct computation. Harder if you compute them: determine the ranges of the various floating-point types.
*/

/*
  printf specifier format flags used:
  %d = signed decimal integer
  %u = unsigned decimal integer
  %f = decimal floating point
  printf length format flags used:
  %h = short integer type
  %l = long integer type
  %ll = long long integer type (standard C, but not supported in Windows)
  %I64 = long long integer type (Windows only method)
  %L = long floating type (standard C, but not supported in Windows)
  Windows does not support long doubles types and stores them as doubles in memory. Source: https://docs.microsoft.com/en-us/cpp/c-language/type-long-double?view=msvc-160
*/

int main()
{
  unsigned char min3, max3;
  min3 = max3 = 0;
  --max3; // cause an underflow from min to get max
  printf("unsigned char range:\t\t%hu - %hu\n", min3, max3);

  char min1, max1;
  min1 = max1 = max3 / 2; // integer division gets max
  min1 *= -1; // if you make max negative and subtract 1 you get min
  --min1;
  printf("char range:\t\t\t%hd - %hd\n", min1, max1);

  signed char min2, max2;
  min2 = max2 = max3 / 2; // integer division gets max
  min2 *= -1; // if you make max negative and subtract 1 you get min
  --min2;
  printf("signed char range:\t\t%hd - %hd\n", min2, max2);

  unsigned short min8, max8;
  min8 = max8 = 0;
  --max8; // cause an underflow from min to get max
  printf("unsigned short range:\t\t%hu - %hu\n", min8, max8);

  unsigned short int min9, max9;
  min9 = max9 = 0;
  --max9; // cause an underflow from min to get max
  printf("unsigned short int range:\t%hu - %hu\n", min9, max9);

  short min4, max4;
  min4 = max4 = max8 / 2; // integer division gets max
  min4 *= -1; // if you make max negative and subtract 1 you get min
  --min4;
  printf("short range:\t\t\t%hd - %hd\n", min4, max4);

  short int min5, max5;
  min5 = max5 = max9 / 2; // integer division gets max
  min5 *= -1; // if you make max negative and subtract 1 you get min
  --min5;
  printf("short int range:\t\t%hd - %hd\n", min5, max5);

  signed short min6, max6;
  min6 = max6 = max8 / 2; // integer division gets max
  min6 *= -1; // if you make max negative and subtract 1 you get min
  --min6;
  printf("signed short range:\t\t%hd - %hd\n", min6, max6);

  signed short int min7, max7;
  min7 = max7 = max9 / 2; // integer division gets max
  min7 *= -1; // if you make max negative and subtract 1 you get min
  --min7;
  printf("signed short int range:\t\t%hd - %hd\n", min7, max7);

  unsigned min13, max13;
  min13 = max13 = 0;
  --max13; // cause an underflow from min to get max
  printf("unsigned range:\t\t\t%u - %u\n", min13, max13);

  unsigned int min14, max14;
  min14 = max14 = 0;
  --max14; // cause an underflow from min to get max
  printf("unsigned int range:\t\t%u - %u\n", min14, max14);

  signed min11, max11;
  min11 = max11 = max13 / 2; // integer division gets max
  min11 *= -1; // if you make max negative and subtract 1 you get min
  --min11;
  printf("signed range:\t\t\t%d - %d\n", min11, max11);

  int min10, max10;
  min10 = max10 = max14 / 2; // integer division gets max
  min10 *= -1; // if you make max negative and subtract 1 you get min
  --min10;
  printf("int range:\t\t\t%d - %d\n", min10, max10);

  signed int min12, max12;
  min12 = max12 = max14 / 2; // integer division gets max
  min12 *= -1; // if you make max negative and subtract 1 you get min
  --min12;
  printf("signed int range:\t\t%d - %d\n", min12, max12);

  unsigned long min19, max19;
  min19 = max19 = 0;
  --max19; // cause an underflow from min to get max
  printf("unsigned long range:\t\t%lu - %lu\n", min19, max19);

  unsigned long int min20, max20;
  min20 = max20 = 0;
  --max20; // cause an underflow from min to get max
  printf("unsigned long int range:\t%lu - %lu\n", min20, max20);

  long min15, max15;
  min15 = max15 = max19 / 2; // integer division gets max
  min15 *= -1; // if you make max negative and subtract 1 you get min
  --min15;
  printf("long range:\t\t\t%ld - %ld\n", min15, max15);

  long int min16, max16;
  min16 = max16 = max20 / 2; // integer division gets max
  min16 *= -1; // if you make max negative and subtract 1 you get min
  --min16;
  printf("long int range:\t\t\t%ld - %ld\n", min16, max16);

  signed long min17, max17;
  min17 = max17 = max19 / 2; // integer division gets max
  min17 *= -1; // if you make max negative and subtract 1 you get min
  --min17;
  printf("signed long range:\t\t%ld - %ld\n", min17, max17);

  signed long int min18, max18;
  min18 = max18 = max20 / 2; // integer division gets max
  min18 *= -1; // if you make max negative and subtract 1 you get min
  --min18; 
  printf("signed long int range:\t\t%ld - %ld\n", min18, max18);

  unsigned long long min25, max25;
  min25 = max25 = 0;
  --max25; // cause an underflow from min to get max
  printf("unsigned long long range:\t%I64u - %I64u\n", min25, max25); // Windows
  printf("unsigned long long range:\t%llu - %llu\n", min25, max25); // C standard

  unsigned long long int min26, max26;
  min26 = max26 = 0;
  --max26; // cause an underflow from min to get max
  printf("unsigned long long int range:\t%I64u - %I64u\n", min26, max26); // Windows
  printf("unsigned long long int range:\t%llu - %llu\n", min26, max26); // C standard

  long long min21, max21;
  min21 = max21 = max25 / 2; // integer division gets max
  min21 *= -1; // if you make max negative and subtract 1 you get min
  --min21;
  printf("long long range:\t\t%I64d - %I64d\n", min21, max21); // Windows
  printf("long long range:\t\t%lld - %lld\n", min21, max21); // C standard

  long long int min22, max22;
  min22 = max22 = max26 / 2; // integer division gets max
  min22 *= -1; // if you make max negative and subtract 1 you get min
  --min21;
  printf("long long int range:\t\t%I64d - %I64d\n", min22, max22); // Windows
  printf("long long int range:\t\t%lld - %lld\n", min22, max22); // C standard

  signed long long min23, max23;
  min23 = max23 = max25 / 2; // integer division gets max
  min23 *= -1; // if you make max negative and subtract 1 you get min
  --min23;
  printf("signed long long range:\t\t%I64d - %I64d\n", min23, max23); // Windows
  printf("signed long long range:\t\t%lld - %lld\n", min23, max23); // C standard

  signed long long int min24, max24;
  min24 = max24 = max26 / 2; // integer division gets max
  min24 *= -1; // if you make max negative and subtract 1 you get min
  --min24;
  printf("signed long long int range:\t%I64d - %I64d\n", min24, max24); // Windows
  printf("signed long long int range:\t%lld - %lld\n", min24, max24); // C standard

  /*
    The Institute of Electrical and Electronics Engineers Standard for Floating-Point Arithmetic (IEEE 754) governs floating-point arithmetic.
    The standard specifies floats (binary32) and doubles (binary64). The data structure for these types consists of the sign, the exponent, and
    the significand (mantissa). The formula for calculating the floating point value using base 2 is as simple as:
    (-1)^sign * mantissa * 2^exponent
    The float has 32 bits of memory. This can represented as:
    11111111111111111111111111111111
    Broken into its components we have the following:
    [1]  [11111111]  [11111111111111111111111]
    ^        ^                  ^
    |        |                  |
    Sign  Exponent          Mantissa
    Sign = 1 bit
    Exponent = 8 bits
    Mantissa = 23 bits
    
    Sign formula = Convert binary to decimal

    Exponent formula = Convert binary to decimal minus exponent bias
    Exponent bias = 2 ^ (exponent bits - 1) - 1 = 2 ^ 7 - 1 = 127
    Exponent formula = Convert binary to decimal - 127

    Mantissa formula = 1 + mantissa value. Mantissa value = sum 2^(negative power) starting at 2^-1, followed by 2^-2, and then 2^-3, etcetera, since 
    the mantissa is after the decimal point. Only sum values when bit is set to 1. For example, the mantissa value of 11010000000000000000000 =
    2^-1 + 2^-2 + 2^4 = 0.5 + 0.25 + 0.0625 = 0.8125. So the mantissa value with the leading 1 is 1.8125

    Knowing this, you can calculate the smallest and biggest positive float.

    To start, the smallest positive float in binary is (exponent 00000000 is reserved in IEEE 754)
    0 00000001 00000000000000000000000
    Sign = 0
    Exponent = 1 - 127 = -126
    Mantissa = 1 + 0 = 1

    Plug these values into the formula to get the smallest positive float:
    (-1)^0 * 1 * 2^-126 = 1 * 1 * 2^-126 = 2^-126 = 1.1754943508222875079687365372222e-38 = 0.000000000000000000000000000000000000011754943508222875079687365372222456778186655567720875215087517062784172594547271728515625
  */
  float smallest, largest;
  smallest = pow(2, -126);
  /*
    The largest positive float is (exponent 11111111 is reserved in IEEE 754)
    0 11111110 11111111111111111111111
    Sign = 0
    Exponent = 254 - 127 = 127
    Mantissa = 1 + (2^-1 + 2^-2 + 2^-3 + 2^-4 + 2^-5 + 2^-6 + 2^-7 + 2^-8 + 2^-9 + 2^-10 + 2^-11 + 2^-12 + 2^-13 + 2^-14 + 2^-15 + 2^-16 + 2^-17 + 2^-18 + 2^-19 +
    2^-20 + 2^-21 + 2^-22 + 2^-23) = 1 + (0.5 + 0.25 + 0.125 + 0.0625 + 0.03125 + 0.015625, ...) = 1 + 0.99999988079071044921875 = 1.99999988079071044921875

    Plugging these values in, the largest positive float is:
    (-1)^0 * 1.99999988079071044921875 * 2^127 = 1 * 1.99999988079071044921875 * 2^127 = 1.99999988079071044921875 * 2^127 = 3.4028234663852885981170418348452e+38 = 340282346638528859811704183484516925440
  */
  float mantissa = 1.0;
  for (int i = 1; i <= 23; ++i)
    mantissa += pow(2, -i);

  largest = mantissa * pow(2, 127);
  printf("float range:\t\t\t%e - %e\n", smallest, largest);
  /*
    Doubles are similar to floats in the standard with the key difference being 11 bits for exponents instead of 8 and 52 bits for the mantissa instead of 23
    With the exponent having 11 bits, the bias changes as well.
    Exponent bias = 2 ^ (exponent bits - 1) - 1 = 2 ^ 10 - 1 = 1023

    The smallest positive double in binary is
    0 00000000001 0000000000000000000000000000000000000000000000000000
    Sign = 0
    Exponent = 1 - 1023 = -1022
    Mantissa = 1 + 0 = 1

    Plug these values into the formula to get the smallest positive double:
    (-1)^0 * 1 * 2^-1022 = 1 * 1 * 2^-1022 = 2^-1022 = 2.2250738585072013830902327173324e-308 = 0.00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002225073858507201383090232717332404064219215980462331830553327416887204434813918195854283159012511020564067339731035811005152434161553460108856012385377718821130777993532002330479610147442583636071921565046942503734208375250806650616658158948720491179968591639648500635908770118304874799780887753749949451580451605050915399856582470818645113537935804992115981085766051992433352114352390148795699609591288891602992641511063466313393663477586513029371762047325631781485664350872122828637642044846811407613911477062801689853244110024161447421618567166150540154285084716752901903161322778896729707373123334086988983175067838846926092773977972858659654941091369095406136467568702398678315290680984617210924625396728515625
  */
  double smallest2, largest2;
  smallest2 = pow(2, -1022);
  /*
    The largest positive double is
    0 11111111110 1111111111111111111111111111111111111111111111111111
    Sign = 0
    Exponent = 2046 - 1023 = 1023
    Mantissa = 1 + (2^-1 + 2^-2 + 2^-3 + 2^-4 + 2^-5 + 2^-6 + 2^-7 + 2^-8 + 2^-9 + 2^-10 + 2^-11 + 2^-12 + 2^-13 + 2^-14 + 2^-15 + ... 2^-50 + 2^-51 + 2^-52) = 
    1 + (0.5 + 0.25 + 0.125 + 0.0625 + 0.03125 + 0.015625, ...) = 1 + 0.9999999999999997779553950749686919152736663818359375 = 1.9999999999999997779553950749686919152736663818359375

    Plugging these values in, the largest positive double is:
    (-1)^0 * 1.9999999999999997779553950749686919152736663818359375 * 2^1023 = 1 * 1.9999999999999997779553950749686919152736663818359375 * 2^1023 =
    1.9999999999999997779553950749686919152736663818359375 * 2^1023 = 1.797693134862315708145274237317e+308 = 89884646028029723523792050055200746080880743333067211581378966141362454199239970316993013729219979853601475663988967503297926632535755454323283279335159487490309142777864967813920124379548441997355399598088320731372600357589290173338188996104869672504612340771096671433431455308810026499793291327606443999232
  */
  double mantissa2 = 1.0;
  for (int i = 1; i <= 52; ++i)
    mantissa2 += pow(2, -i);

  largest2 = mantissa2 * pow(2, 1023);
  printf("double range:\t\t\t%e - %e\n", smallest2, largest2);
  /*
    IEEE 754 allows for the precision formats to be extended. Consequently, the x86 extended precision format was created which is commonly used to store the
    long double data type (but not always!). This format uses the same formulas mentioned above, but the number of bits used and how they are used are different.
    Sign = 1 bit
    Exponent = 15 bits
    Mantissa = 64 bits
    Exponent bias = 2 ^ (exponent bits - 1) - 1 = 2 ^ 14 - 1 = 16383

    The smallest positive long double in binary is
    0 000000000000001 0000000000000000000000000000000000000000000000000000000000000000
    Sign = 0
    Exponent = 1 - 16383 = -16382
    Mantissa = 1 + 0 = 1

    Plug these values into the formula to get the smallest positive long double:
    (-1)^0 * 1 * 2^-16382 = 1 * 1 * 2^-16382 = 2^-16382 = 3.3621031431120935062626778173218e-4932 = (too big to display)
  */
  long double smallest3, largest3;
  smallest3 = powl(2, -16382);
  /*
    The largest positive long double is
    0 111111111111110 1111111111111111111111111111111111111111111111111111111111111111
    Sign = 0
    Exponent = 32766 - 16383 = 16383
    Mantissa = 1 + (2^-1 + 2^-2 + 2^-3 + 2^-4 + 2^-5 + 2^-6 + 2^-7 + 2^-8 + 2^-9 + 2^-10 + 2^-11 + 2^-12 + 2^-13 + 2^-14 + 2^-15 + ... 2^-62 + 2^-63 + 2^-64) = 
    1 + (0.5 + 0.25 + 0.125 + 0.0625 + 0.03125 + 0.015625, ...) = 1 + 0.9999999999999999999457898913757247782996273599565029144287109375 = 
    1.9999999999999999999457898913757247782996273599565029144287109375

    Plugging these values in, the largest positive long double is:
    (-1)^0 * 1.9999999999999999999457898913757247782996273599565029144287109375 * 2^16383 = 1 * 1.9999999999999999999457898913757247782996273599565029144287109375 * 2^16383 =
    1.9999999999999999999457898913757247782996273599565029144287109375 * 2^16383 = 1.1897314953572317650535115898294e+4932 = (too big to display)
    Note: On Windows, long doubles are treated like regular doubles so the results will be wrong
  */
  // doing the correct calculations will overflow largest3 to inf due to rounding errors.
  // Skipping the 64th bit in the mantissa3 calculation by not adding 2^-64 before multiplying it by 2^16383 prevents the overflow and still equals the same value in float.h.
  // This is because the long double can't store that kind of precision anyway.
  long double mantissa3 = 1.0;
  for (int i = 1; i <= 63; ++i)
    mantissa3 += powl(2.0, -i);
  largest3 = mantissa3 * powl(2.0, 16383.0);
  printf("long double range:\t\t%Le - %Le\n", smallest3, largest3);
   
  return 0;
}
