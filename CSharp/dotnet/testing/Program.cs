// See https://aka.ms/new-console-template for more information
double max = double.MaxValue;
double min = double.MinValue;
Console.WriteLine($"The range of double is {min} to {max}");
double what = max + 3.0;
double whaat = min - 3.0;
Console.WriteLine($"An example of overflow, not really it clamps to max: {what}");
Console.WriteLine($"An example of underflow, not really it clamps to min: {whaat}");
double inf = double.PositiveInfinity;
Console.WriteLine($"Infinity example: {inf}");
