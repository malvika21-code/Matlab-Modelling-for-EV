%if else loop
% display only even numbers
clc
clear all
a=13; %value of a can be changes as needed

if rem(a,2)==0 %means reminder of a/2 is 0
     disp('the number is even and its value is') %use '' for words or alphabets without space
     disp(a)
 else
     disp('the number is not even')
 end

%display only even number less than or equal to 100
  a=1200;
 
  if rem(a,2)==0 && a<=100
      disp('the number is even and its value is') 
     disp(a)
 else
     disp('the number is not even')
  end
 
 %display only even numbers less than 100
 a=12;
 
  if rem(a,2)==0 && a<100
      disp('the number is even and its value is') 
    disp(a)
 else
     disp('the number is not even')
  end
%WHILE LOOP
 a=10;

 while a<100 %loop keeops running and value of a is updates to 100
     a=a+1;
 end