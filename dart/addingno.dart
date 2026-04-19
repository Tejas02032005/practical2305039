import 'dart:io';

void main() {
  
  stdout.write('enter the first number: ');
  //Read the input from the user (returns a nullable string)
  String? input1 = stdin.readLineSync();
  
  //Prompt the user to enter the second number
  stdout.write('Enter the second number: ');
  //Read the input from the user (returns a nullable string)
  String? input2 = stdin.readLineSync();
  
  //check if inputs are not nullable before parsing
  if (input1 != null && input2 != null) {
    try{
      //Parse the input strings into integers
      int num1 = int.parse(input1);
      int num2 = int.parse(input2);
      
      //Calculate the sum
      int sum = num1 + num2;
      
      //print the result
      print('The sum of $num1 and $num2 is : $sum');
      
    }
    catch(e){
      //handle cases where the nput is not a valid integer.
      
      print('Invalid input. please enter valid numbers');
    }
  }
  else{
    print('Error reading input one or both input were null');
  }
}
