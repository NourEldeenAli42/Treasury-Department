import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:treasury_department/utils/Data%20Models/student_data_model.dart';
import 'package:treasury_department/utils/Database/db_connector.dart';

class StudentCRUD {
  static final Database db = DBConnector.db;

  // Insert Operations

  static Future<int> insert({required Student student}) async {
    return await db.insert('Students', {
      'student_id': student.studentId,
      'name': student.name,
      'national_id': student.nationalId,
      'department': student.department.toString().split('.').last,
      'level': student.level,
    }, conflictAlgorithm: ConflictAlgorithm.fail);
  }

  // Select Operations

  static Future<List<Student>> getAllStudents() async {
    final List<Map<String, dynamic>> maps = await db.query('Students');
    return List.generate(maps.length, (i) {
      return Student.fromMap(maps[i]);
    });
  }

  static Future<Student?> getStudentById(int studentId) async {
    final List<Map<String, dynamic>> maps = await db.query(
      'Students',
      where: 'student_id = ?',
      whereArgs: [studentId],
    );
    if (maps.isNotEmpty) {
      return Student.fromMap(maps.first);
    }
    final List<Map<String, dynamic>> mapsByNationalId = await db.query(
      'Students',
      where: 'national_id = ?',
      whereArgs: [studentId],
    );
    if (mapsByNationalId.isNotEmpty) {
      return Student.fromMap(mapsByNationalId.first);
    }
    return null;
  }

  // Update Operations
  static Future<int> updateStudent({required Student student}) async {
    final Map<String, dynamic> updatedValues = {};
    updatedValues['name'] = student.name;
    updatedValues['national_id'] = student.nationalId;
    updatedValues['department'] = student.department.toString().split('.').last;
    updatedValues['level'] = student.level;

    return await db.update(
      'Students',
      updatedValues,
      where: 'student_id = ?',
      whereArgs: [student.studentId],
    );
  }

  // Delete Operations
  static Future<int> deleteStudent({required Student student}) async {
    return await db.delete(
      'Students',
      where: 'student_id = ?',
      whereArgs: [student.studentId],
    );
  }
}
