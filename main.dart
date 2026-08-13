import 'dart:io';

void main(){
  //This part is where the user input there name
  stdout.write("Enter you Name: ");
  String? userName = stdin.readLineSync();

  //This part is where the user input there age
  stdout.write("Enter you age: ");
  int? userAge = int.tryParse(stdin.readLineSync() ?? ' ');

  //This part is where the entered scores stored
  List<int> scores = [];

  //The user enters quiz scores 3 times
  for (int i = 0; i < 3; i++) {
    stdout.write("Enter Quiz ${i + 1}: ");
    int? s = int.tryParse(stdin.readLineSync() ?? ' ');
      if(s == null){
            print("Invalid input");
            s = 0;        
          }
          scores.add(s);
  }
  //This part sums the scores from the score list
    int sum = 0;
    for(int n in scores){
        sum += n;
    }
  //This computes the average sum is the total sum of score divided by how many scores was entered which is 3
  double average = sum / scores.length;

  print('Average: ${average}');

  //This part is when the user achieve greater or equal 75 it will print your status and remark
  if(average >= 75){
    print("Status: Passed");
    print("Remark: Good job, keep it up!");
  }
  //This part is when the user achieve less than 75 it will print your status and remark
  else{
    print("Status: Failed");
    print("Study more");
  }

}

