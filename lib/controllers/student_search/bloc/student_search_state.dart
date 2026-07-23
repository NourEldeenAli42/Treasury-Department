part of 'student_search_bloc.dart';

@immutable
sealed class StudentSearchState {}

final class StudentSearchInitial extends StudentSearchState {}

final class StudentSearchLoading extends StudentSearchState {}

abstract class StudentLoaded extends StudentSearchState {
  final Student student; // Replace 'dynamic' with the actual type of your student object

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

final class StudentSearchError extends StudentSearchState {
  final int studentId;
  final String message;

  StudentSearchError({required this.message,required this.studentId });
}