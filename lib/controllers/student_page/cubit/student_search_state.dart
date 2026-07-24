part of 'student_search_cubit.dart';

@immutable
sealed class StudentSearchState {}

final class StudentSearchInitial extends StudentSearchState {}

final class StudentSearchLoading extends StudentSearchState {}

final class ExportStudentsLoading extends StudentSearchLoading {}

final class StudentSearchSuccess extends StudentSearchState {
  final List<Student> students;

  StudentSearchSuccess(this.students);
}

final class ExcelExportSuccess extends StudentSearchSuccess {
  ExcelExportSuccess(super.students);
}

final class StudentCreateSuccess extends StudentSearchSuccess {
  StudentCreateSuccess(super.students);
}

final class StudentSearchError extends StudentSearchState {
  final String message;

  StudentSearchError({required this.message});
}
