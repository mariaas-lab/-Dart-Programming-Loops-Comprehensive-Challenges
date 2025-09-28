import 'dart:io';

void main() {
  print('=== Student Report System ===');

  List<Student> students = [];
  List<String> subjects = [];
  int passCount = 0;

  stdout.write('Enter number of subjects: ');
  int? subjectCount = int.tryParse(stdin.readLineSync() ?? '');
  if (subjectCount == null || subjectCount <= 0) {
    print('Invalid number of subjects.');
    return;
  }

  for (int i = 0; i < subjectCount; i++) {
    stdout.write('Subject ${i + 1} name: ');
    String? subjectName = stdin.readLineSync();
    if (subjectName == null || subjectName.trim().isEmpty) {
      print('Invalid subject name.');
      return;
    }
    subjects.add(subjectName.trim());
  }

  stdout.write('Enter number of students: ');
  int? totalStudents = int.tryParse(stdin.readLineSync() ?? '');
  if (totalStudents == null || totalStudents <= 0) {
    print('Invalid number of students.');
    return;
  }

  for (int i = 0; i < totalStudents; i++) {
    print('\nEnter details for student ${i + 1}:');

    stdout.write('Name: ');
    String? name = stdin.readLineSync();
    if (name == null || name.trim().isEmpty) {
      print('Invalid name.');
      return;
    }

    Map<String, int> marks = {};
    for (var subject in subjects) {
      stdout.write('Marks for $subject: ');
      int? mark = int.tryParse(stdin.readLineSync() ?? '');
      if (mark == null || mark < 0 || mark > 100) {
        print('Invalid marks.');
        return;
      }
      marks[subject] = mark;
    }

    Student student = Student(name.trim(), marks);
    student.calculateAverage();
    student.calculateGrade();
    student.calculateStatus();

    if (student.status == 'Pass') passCount++;

    students.add(student);
  }

  double classTotalAverage = 0.0;
  Student? highestScorer;
  double highestAverage = 0.0;

  for (var student in students) {
    classTotalAverage += student.average;

    if (student.average > highestAverage) {
      highestAverage = student.average;
      highestScorer = student;
    }

    print('\nStudent : ${student.name}');
    print(
      'Subjects : ${student.subjectsMarks.entries.map((e) => '${e.key} (${e.value})').join(' , ')}',
    );
    print('Average : ${student.average.toStringAsFixed(1)}');
    print('Grade : ${student.grade}');
    print('Status : ${student.status}');
  }

  double classAverage = classTotalAverage / students.length;
  double passRate = (passCount / students.length) * 100;

  print('\nClass Summary :');
  print('Total Students : ${students.length}');
  print('Class Average : ${classAverage.toStringAsFixed(1)}');
  if (highestScorer != null) {
    print(
      'Highest Scorer : ${highestScorer.name} (${highestScorer.average.toStringAsFixed(1)})',
    );
  }
  print('Subjects taught : ${subjects.length}');
  print('Pass Rate : ${passRate.toStringAsFixed(0)}%');
}

class Student {
  String name;
  Map<String, int> subjectsMarks;
  double average = 0.0;
  String grade = '';
  String status = '';

  Student(this.name, this.subjectsMarks);

  void calculateAverage() {
    int total = subjectsMarks.values.reduce((a, b) => a + b);
    average = total / subjectsMarks.length;
  }

  void calculateGrade() {
    if (average >= 90)
      grade = 'A';
    else if (average >= 80)
      grade = 'B';
    else if (average >= 70)
      grade = 'C';
    else if (average >= 60)
      grade = 'D';
    else
      grade = 'F';
  }

  void calculateStatus() {
    status = average >= 60 ? 'Pass' : 'Fail';
  }
}
