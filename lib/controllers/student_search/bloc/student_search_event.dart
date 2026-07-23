part of 'student_search_bloc.dart';

@immutable
sealed class StudentSearchEvent {
}

class SearchStudentByIdEvent extends StudentSearchEvent {
  final int studentId;

  SearchStudentByIdEvent(this.studentId);
}

class CreateStudentEvent extends StudentSearchEvent {
  final int studentId;
  final String name;
  final int nationalId;
  final Department department;
  final int level;

  CreateStudentEvent({
    required this.studentId,
    required this.name,
    required this.nationalId,
    required this.department,
    required this.level,
  });
}
class ClearStudentEvent extends StudentSearchEvent {}

class EnterEditModeEvent extends StudentSearchEvent {}