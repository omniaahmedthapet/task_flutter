//* Part 1

Set<String> students = {"Alice", "Bob"};

void addStudent(String name) {
  if (name.isEmpty) return;
  students.add(name);
}

void printStudents(Iterator<String> it) {
  if (!it.moveNext()) return;
  print("Student Name: ${it.current}");
  printStudents(it);
}

void showAllStudents() {
  students.forEach((s) => print("- $s"));
}

void mergeNewStudents(Set<String> newBatch) {
  students = {...students, ...newBatch};
}

//*  Part 2

Map<String, List<double>> studentData = {};

void addCourse(String student, String course, [double grade = 0]) {
  if (!studentData.containsKey(student)) {
    studentData[student] = [];
  }
  studentData[student]!.add(grade);
}

double averageGrade(String student) {
  var grades = studentData[student];
  if (grades == null || grades.isEmpty) return 0;

  double total = grades.fold(0, (sum, g) => sum + g);
  return total / grades.length;
}

void main() {
  addStudent("Ahmed");
  addStudent("Sara");

  var incoming = {"Mona", "Hamza"};
  mergeNewStudents(incoming);

  print("--- List after merging (Recursive) ---");
  printStudents(students.iterator);

  print("\n--- List using forEach ---");
  showAllStudents();

  addCourse("Ahmed", "Math", 90);
  addCourse("Ahmed", "Physics", 80);
  addCourse("Mona", "CS");
  print("\n--- Grades Summary ---");
  print("Ahmed's Avg: ${averageGrade("Ahmed")}");
  print("Mona's Avg: ${averageGrade("Mona")}");
}
