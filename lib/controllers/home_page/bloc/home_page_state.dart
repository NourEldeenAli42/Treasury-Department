part of 'home_page_bloc.dart';

@immutable
sealed class HomePageState {}

final class StudentSearchInitial extends HomePageState {}

final class StudentSearchLoading extends HomePageState {}

abstract class StudentLoaded extends HomePageState {
  final Student
  student; // Replace 'dynamic' with the actual type of your student object

  StudentLoaded(this.student);
}

class StudentSearchSuccess extends StudentLoaded {
  StudentSearchSuccess(super.student);
}

class StudentCreatedSuccess extends StudentLoaded {
  StudentCreatedSuccess(super.student);
}

class StudentEditMode extends StudentLoaded {
  StudentEditMode(super.student);
}

final class StudentSearchError extends HomePageState {
  final int studentId;
  final String message;

  StudentSearchError({required this.message, required this.studentId});
}
