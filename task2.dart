import 'dart:io';

void main() {

  List<String> students = [];
  List<List<int>> grades = [];

  print("Enter number of students:");
  int studentCount = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < studentCount; i++) {

    print("Enter student name:");
    String name = stdin.readLineSync()!;
    students.add(name);

    print("Enter number of subjects:");
    int subjectCount = int.parse(stdin.readLineSync()!);

    List<int> subjectGrades = [];

    for (int j = 0; j < subjectCount; j++) {
      print("Enter grade for subject ${j + 1}:");
      int grade = int.parse(stdin.readLineSync()!);
      subjectGrades.add(grade);
    }

    grades.add(subjectGrades);
  }

  while (true) {

    print("\nMenu:");
    print("1. Show All Results");
    print("2. Search Student");
    print("3. Exit");

    int choice = int.parse(stdin.readLineSync()!);

    switch (choice) {

      case 1:

        for (int i = 0; i < students.length; i++) {

          double avg = grades[i].reduce((a,b)=>a+b) / grades[i].length;

          String letter;

          if (avg >= 90) {
            letter = "A";
          } else if (avg >= 80) {
            letter = "B";
          } else if (avg >= 70) {
            letter = "C";
          } else {
            letter = "F";
          }

          print("${students[i].toUpperCase()} - Avg: ${avg.toStringAsFixed(2)} - Grade: $letter");
        }

        break;

      case 2:

        print("Enter student name:");
        String search = stdin.readLineSync()!;

        bool found = false;

        for (int i = 0; i < students.length; i++) {

          if (students[i].toLowerCase() == search.toLowerCase()) {

            double avg = grades[i].reduce((a,b)=>a+b) / grades[i].length;

            print("Average: ${avg.round()}");

            found = true;
            break;
          }
        }

        if (!found) {
          print("Student not found");
        }

        break;

      case 3:
        print("Program Ended");
        return;

      default:
        print("Invalid option");
    }
  }
}