import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:treasury_department/utils/Data%20Models/student_data_model.dart';
import 'package:treasury_department/utils/Database/Tables%20CRUD/student_crud.dart';
import 'package:treasury_department/utils/excel/excel_service.dart';
import 'package:treasury_department/utils/excel/table_templates/students_data_report.dart';

part 'student_search_state.dart';

class StudentSearchCubit extends Cubit<StudentSearchState> {
  StudentSearchCubit() : super(StudentSearchInitial());

  late final List<Student> allStudents;

  Future<List<Student>> loadAllStudents() async {
    emit(StudentSearchLoading());
    final List<Student> results = await StudentCRUD.getAllStudents();
    allStudents = results;
    if (results.isEmpty) {
      emit(StudentSearchError(message: 'لا يوجد طلاب في قاعدة البيانات'));
      return [];
    }
    emit(StudentSearchSuccess(results));
    return results;
  }

  Future<List<Student>> searchStudents(String query) async {
    emit(StudentSearchLoading());
    final filteredResults = allStudents.where((student) {
      final nameLower = student.name.toLowerCase();
      final id = student.studentId.toString();
      final nationalId = student.nationalId.toString();
      final queryLower = query.toLowerCase();
      return nameLower.contains(queryLower) ||
          nationalId.contains(queryLower) ||
          id.contains(queryLower);
    }).toList();
    emit(StudentSearchSuccess(filteredResults));
    return filteredResults;
  }

  Future<void> addStudent(Student student) async {
    emit(StudentSearchLoading());
    try {
      await StudentCRUD.insert(student: student);
      final List<Student> updatedStudents = await StudentCRUD.getAllStudents();
      emit(StudentCreateSuccess(updatedStudents));
    } catch (e) {
      emit(StudentSearchError(message: 'فشل في إضافة الطالب: ${e.toString()}'));
    }
  }

  Future<void> exportStudentsExcel() async {
    emit(ExportStudentsLoading());
    try {
      final students = await StudentCRUD.getAllStudents();
      if (students.isEmpty) {
        emit(StudentSearchError(message: 'لا يوجد بيانات لتصديرها'));
        return;
      }
      await ExcelService.exportToExcel(
        excel: await StudentsDataReport.generateReport(students),
        fileName: 'تقرير بيانات الطلاب',
      );
      emit(ExcelExportSuccess(students));
    } catch (e) {
      emit(
        StudentSearchError(message: 'فشل في تصدير البيانات: ${e.toString()}'),
      );
    }
  }
}
