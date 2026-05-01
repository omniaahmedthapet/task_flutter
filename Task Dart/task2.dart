import 'dart:io';

void main() {
  List<String> names = [];
  List<List<double>> studentGrades = [];

  print("--- Student Grade Management System ---");

  int? numStudents = _promptInt("How many students would you like to enter? ");
  if (numStudents == null || numStudents <= 0) {
    print("Invalid number of students. Exiting.");
    return;
  }

  for (int i = 0; i < numStudents; i++) {
    print("\n--- Student #${i + 1} ---");

    stdout.write("Enter student name: ");
    String name = stdin.readLineSync() ?? "Unknown";
    names.add(name);

    int? numSubjects = _promptInt("How many subjects for $name? ");
    List<double> grades = [];

    for (int j = 0; j < (numSubjects ?? 0); j++) {
      double? grade = _promptDouble("  Enter grade for subject ${j + 1}: ");
      grades.add(grade ?? 0.0);
    }
    studentGrades.add(grades);
  }

  while (true) {
    print("\n========= MENU =========");
    print("1. Show All Results");
    print("2. Search Student");
    print("3. Exit");
    stdout.write("Select an option (1-3): ");

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        _showAllResults(names, studentGrades);
        break;
      case '2':
        _searchStudent(names, studentGrades);
        break;
      case '3':
        print("Exiting program. Goodbye!");
        return;
      default:
        print("Invalid option. Please try again.");
    }
  }
}

void _showAllResults(List<String> names, List<List<double>> allGrades) {
  print("\n--- All Student Results ---");
  for (int i = 0; i < names.length; i++) {
    double average = _calculateAverage(allGrades[i]);
    String letterGrade = _getLetterGrade(average);

    print("Student: ${names[i].toUpperCase()}");
    print("Average: ${average.toStringAsFixed(2)}");
    print("Grade:   $letterGrade");
    print("---------------------------");
  }
}

void _searchStudent(List<String> names, List<List<double>> allGrades) {
  stdout.write("Enter the name to search for: ");
  String? searchName = stdin.readLineSync()?.toLowerCase();
  bool found = false;

  for (int i = 0; i < names.length; i++) {
    if (names[i].toLowerCase() == searchName) {
      double average = _calculateAverage(allGrades[i]);
      print("Result: ${names[i]} has an average of ${average.round()}.");
      found = true;
      break;
    }
  }

  if (!found) {
    print("Error: Student '$searchName' not found.");
  }
}

double _calculateAverage(List<double> grades) {
  if (grades.isEmpty) return 0.0;
  double sum = grades.reduce((a, b) => a + b);
  return sum / grades.length;
}

String _getLetterGrade(double average) {
  if (average >= 90) return "A";
  if (average >= 80) return "B";
  if (average >= 70) return "C";
  return "F";
}

int? _promptInt(String prompt) {
  while (true) {
    stdout.write(prompt);
    String? input = stdin.readLineSync();
    int? value = int.tryParse(input ?? "");
    if (value != null) return value;
    print("Invalid input. Please enter a whole number.");
  }
}

double? _promptDouble(String prompt) {
  while (true) {
    stdout.write(prompt);
    String? input = stdin.readLineSync();
    double? value = double.tryParse(input ?? "");
    if (value != null) return value;
    print("Invalid input. Please enter a valid decimal number.");
  }
}
