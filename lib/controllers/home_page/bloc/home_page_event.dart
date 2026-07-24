part of 'home_page_bloc.dart';

@immutable
sealed class HomePageEvent {}

class SearchStudentByIdEvent extends HomePageEvent {
  final int studentId;

  SearchStudentByIdEvent(this.studentId);
}

class CreateStudentEvent extends HomePageEvent {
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

class ClearStudentEvent extends HomePageEvent {}

class EnterEditModeEvent extends HomePageEvent {}
