import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:treasury_department/shared/enums/department.dart';
import 'package:treasury_department/utils/Data%20Models/student_data_model.dart';
import 'package:treasury_department/utils/Database/Tables%20CRUD/student_crud.dart';

part 'home_page_event.dart';
part 'home_page_state.dart';

class HomePageBloc extends Bloc<HomePageEvent, HomePageState> {
  HomePageBloc() : super(StudentSearchInitial()) {
    on<HomePageEvent>((event, emit) async {
      if (event is SearchStudentByIdEvent) {
        log('Searching for student with ID: ${event.studentId}');
        if (event.studentId <= 0) {
          emit(StudentSearchInitial());
          return;
        }
        emit(StudentSearchLoading());
        final student = await StudentCRUD.getStudentById(event.studentId);
        if (student != null) {
          emit(StudentSearchSuccess(student));
        } else {
          emit(
            StudentSearchError(
              message: 'لم يتم العثور على الطالب بالرقم ${event.studentId}',
              studentId: event.studentId,
            ),
          );
        }
      } else if (event is CreateStudentEvent) {
        emit(StudentSearchLoading());
        final existingStudent = await StudentCRUD.getStudentById(
          event.studentId,
        );
        log(existingStudent?.name ?? 'No existing student found');
        if (existingStudent != null) {
          StudentCRUD.updateStudent(
            student: Student(
              studentId: event.studentId,
              name: event.name,
              nationalId: event.nationalId,
              department: event.department,
              level: event.level,
            ),
          );
          emit(
            StudentSearchSuccess(
              Student(
                studentId: event.studentId,
                name: event.name,
                nationalId: event.nationalId,
                department: event.department,
                level: event.level,
              ),
            ),
          );
        } else {
          final newStudent = Student(
            studentId: event.studentId,
            name: event.name,
            nationalId: event.nationalId,
            department: event.department,
            level: event.level,
          );
          final success = await StudentCRUD.insert(student: newStudent);
          if (success != 0) {
            emit(StudentCreatedSuccess(newStudent));
          } else {
            emit(
              StudentSearchError(
                message: 'فشل إنشاء الطالب بالرقم ${event.studentId}',
                studentId: event.studentId,
              ),
            );
          }
        }
      } else if (event is ClearStudentEvent) {
        emit(StudentSearchInitial());
      } else if (event is EnterEditModeEvent) {
        emit(StudentEditMode((state as StudentLoaded).student));
      }
    });
  }
}
