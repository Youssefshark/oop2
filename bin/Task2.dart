class Person {
  String name;
  String address;

  Person(this.name, this.address);

  @override
  String toString() {
    return '$name($address)';
  }
}

class Student extends Person {
  int numCourses = 0;
  List<String> courses = [];
  List<int> grades = [];

  Student(String name, String address)
      : super(name, address);

  void addCourseGrade(String course, int grade) {
    courses.add(course);
    grades.add(grade);
    numCourses++;
  }

  void printGrades() {
    for (int i = 0; i < numCourses; i++) {
      print('${courses[i]}: ${grades[i]}');
    }
  }

  double getAverageGrades() {
    if (numCourses == 0) {
      return 0.0;
    }

    int sum = 0;

    for (int grade in grades) {
      sum += grade;
    }

    return sum / numCourses;
  }

  @override
  String toString() {
    return 'Student: ${super.toString()}';
  }
}

class Teacher extends Person {
  int numCourses = 0;
  List<String> courses = [];

  Teacher(String name, String address)
      : super(name, address);

  bool addCourse(String course) {
    if (courses.contains(course)) {
      return false;
    }

    courses.add(course);
    numCourses++;

    return true;
  }

  bool removeCourse(String course) {
    if (!courses.contains(course)) {
      return false;
    }

    courses.remove(course);
    numCourses--;

    return true;
  }

  @override
  String toString() {
    return 'Teacher: ${super.toString()}';
  }
}

void main() {
  Student student = Student(
      'Ahmed', 'Alexandria'
  );

  student.addCourseGrade('Dart', 90);
  student.addCourseGrade('Flutter', 80);
  student.addCourseGrade('OOP', 100);

  print(student);
  student.printGrades();

  print('Average: ${student.getAverageGrades()}');

  print('----------------');

  Teacher teacher = Teacher(
      'Mohamed', 'Cairo'
  );

  print(teacher);

  print(teacher.addCourse('Dart'));
  print(teacher.addCourse('Flutter'));
  print(teacher.addCourse('Dart'));

  print(teacher.removeCourse('Flutter'));
  print(teacher.removeCourse('Java'));

  print('Courses: ${teacher.courses}');
  print('Number of courses: ${teacher.numCourses}');
}
