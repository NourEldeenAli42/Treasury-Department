import 'package:treasury_department/shared/enums/department.dart';

class Student {
  int studentId;
  String name;
  int nationalId;
  Department department;
  int level;
  Student({
    required this.studentId,
    required this.name,
    required this.nationalId,
    required this.department,
    required this.level,
  });

  Student.fromMap(Map<String, dynamic> map)
      : studentId = map['student_id'],
        name = map['name'],
        nationalId = map['national_id'],
        department = Department.values.firstWhere(
            (e) => e.toString().split('.').last == map['department']),
        level = map['level'];
}