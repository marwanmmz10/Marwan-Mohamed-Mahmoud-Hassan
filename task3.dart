Set<String> students = {};

Map<String, List<int>> courses = {};

void addStudent(String name) {
  students.add(name);
}

void printStudents(List<String> list, int i) {
  if (i == list.length) return;

  print(list[i]);
  printStudents(list, i + 1);
}

void addCourse(String student, String course, [int grade = 0]) {
  courses.putIfAbsent(student, () => []);
  courses[student]!.add(grade);
}

double averageGrade(String student) {
  var g = courses[student];

  if (g == null || g.isEmpty) return 0;

  return g.reduce((a, b) => a + b) / g.length;
}

void main() {

  addStudent("Ahmad");
  addStudent("Ali");
  addStudent("Omar");

  print("Lambda print:");
  students.forEach((s) => print(s));

  print("\nRecursive print:");
  printStudents(students.toList(), 0);

  Set<String> newStudents = {"Mona", "Khaled"};
  students = {...students, ...newStudents};

  addCourse("Ahmad", "Math", 90);
  addCourse("Ali", "Physics", 80);
  addCourse("Omar", "Math", 70);

  print("\nAverage:");

  courses.forEach((s, g) {
    print("$s : ${averageGrade(s)}");
  });
}