import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:treasury_department/controllers/student_search/bloc/student_search_bloc.dart';
import 'package:treasury_department/shared/enums/department.dart';
import 'package:treasury_department/shared/widgets/data_field.dart';
import 'package:treasury_department/shared/widgets/global_snackbar.dart';
import 'package:treasury_department/utils/Dialogs/create_student_dialog.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<StudentSearchBloc, StudentSearchState>(
      listener: (context, state) {
        if (state is StudentSearchError) {
          GlobalSnackBar.showError(context, message: state.message);
          showAdaptiveDialog(
            context: context,
            builder: (builderContext) {
              return BlocProvider.value(
                value: context.read<StudentSearchBloc>(),
                child: CreateStudentDialog(studentId: state.studentId),
              );
            },
          );
        } else if (state is StudentCreatedSuccess) {
          GlobalSnackBar.showSuccess(
            context,
            message: 'تم إنشاء الطالب بالرقم ${state.student.studentId} بنجاح',
          );
        } else if (state is StudentSearchSuccess) {
          GlobalSnackBar.showSuccess(
            context,
            message: 'تم العثور على الطالب بالرقم ${state.student.studentId}',
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Container(
              padding: const .all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: .center,
                  children: [
                    Icon(
                      Icons.search,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'ابحث عن الطلاب',
                      style: TextStyle(
                        fontSize: 24,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: BlocBuilder<StudentSearchBloc, StudentSearchState>(
                  builder: (context, state) {
                    return TextField(
                      enabled: state is! StudentLoaded,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(
                        hintText: '(ID) ابحث عن الطلاب باستخدام الـ',
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (value) async {
                        final id = int.tryParse(value);
                        if (id == null) return;
                        context.read<StudentSearchBloc>().add(
                          SearchStudentByIdEvent(id),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<StudentSearchBloc, StudentSearchState>(
              builder: (context, state) {
                if (state is StudentLoaded) {
                  return Row(
                    children: [
                      Wrap(
                        spacing: 16,
                        children: [
                          DataField(
                            label: 'اسم الطالب',
                            value: state.student.name,
                          ),
                          DataField(
                            label: 'الرقم القومي',
                            value: state.student.nationalId.toString(),
                          ),
                          DataField(
                            label: 'القسم',
                            value: state.student.department.arabic,
                          ),
                          DataField(
                            label: 'المستوى',
                            value: state.student.levelText,
                          ),
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {
                          context.read<StudentSearchBloc>().add(
                            ClearStudentEvent(),
                          );
                        },
                        color: Theme.of(context).colorScheme.onError,
                        style: IconButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.error,
                        ),
                        icon: const Icon(Icons.clear),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: () {
                          showAdaptiveDialog(
                            context: context,
                            builder: (builderContext) {
                              return BlocProvider.value(
                                value: context.read<StudentSearchBloc>(),
                                child: CreateStudentDialog(
                                  studentId: state.student.studentId,
                                  student: state.student,
                                ),
                              );
                            },
                          );
                        },
                        style: IconButton.styleFrom(
                          side: BorderSide(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        icon: const Icon(Icons.edit),
                      ),
                    ],
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
