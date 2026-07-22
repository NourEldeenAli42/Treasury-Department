import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:treasury_department/utils/Data%20Models/student_data_model.dart';
import 'package:treasury_department/utils/Database/db_connector.dart';
import 'package:treasury_department/shared/enums/department.dart';
class StudentCRUD{
  final Database db = DBConnector.db;
  
  // Insert Operations

  Future<int> insert(
    {required int studentId,required String name, required int nationalId, required Department department, required int level}
  ) async {
    return await db.insert(
      'Students',
      {
        'student_id': studentId,
        'name': name,
        'national_id': nationalId,
        'department': department.toString().split('.').last,
        'level': level,
      },
      conflictAlgorithm: ConflictAlgorithm.fail,
    );
  }

  // Select Operations

  Future<List<Student>> getAllStudents() async {
    final List<Map<String, dynamic>> maps = await db.query('Students');
    return List.generate(maps.length, (i) {
      return Student.fromMap(maps[i]);
    });
  }
  Future<Student?> getStudentById(int studentId) async {
    final List<Map<String, dynamic>> maps = await db.query(
      'Students',
      where: 'student_id = ?',
      whereArgs: [studentId],
    );
    if (maps.isNotEmpty) {
      return Student.fromMap(maps.first);
    }
    return null;
  }

  // Update Operations
  Future<int> updateStudent(int studentId, {String? name, int? nationalId, Department? department, int? level}) async {
    final Map<String, dynamic> updatedValues = {};
    if (name != null) updatedValues['name'] = name;
    if (nationalId != null) updatedValues['national_id'] = nationalId;
    if (department != null) updatedValues['department'] = department.toString().split('.').last;
    if (level != null) updatedValues['level'] = level;

    return await db.update(
      'Students',
      updatedValues,
      where: 'student_id = ?',
      whereArgs: [studentId],
    );
  }

  // Delete Operations
  Future<int> deleteStudent(int studentId) async {
    return await db.delete(
      'Students',
      where: 'student_id = ?',
      whereArgs: [studentId],
    );
  }
}
