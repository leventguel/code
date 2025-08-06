clc;
clear all;

integer_array=round(rand(25))

function converted_output_string = Listing3_1(integer_array)

while  (max((integer_array < 0) | (integer_array > 25))) > 0
   error('The integer value provided has to be situated between 0 and 25. Please, try again!');
end

v=converted_output_string = char(integer_array + 'a')
disp(v);
