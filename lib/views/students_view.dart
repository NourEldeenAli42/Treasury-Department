import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:treasury_department/controllers/student_page/cubit/student_search_cubit.dart';
import 'package:treasury_department/shared/enums/department.dart';
import 'package:treasury_department/shared/widgets/global_snackbar.dart';
import 'package:treasury_department/utils/Dialogs/create_student_dialog.dart';

class StudentsView extends StatefulWidget {
  const StudentsView({super.key});

  @override
  State<StudentsView> createState() => _StudentsViewState();
}

class _StudentsViewState extends State<StudentsView> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<StudentSearchCubit, StudentSearchState>(
      listener: (context, state) {
        if (state is StudentCreateSuccess) {
          GlobalSnackBar.showSuccess(
            context,
            message:
                'تم إنشاء الطالب بالرقم ${state.students.last.studentId} بنجاح',
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            const Text(
              'إدارة الطلاب',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                SearchBar(
                  padding: .all(const .all(8)),
                  leading: Icon(
                    Icons.search,
                    color: Theme.of(context).primaryColor,
                  ),
                  hintText:
                      ' (ID) ابحث عن الطلاب باستخدام الاسم أو الرقم القومي أو',
                  onChanged: (value) {
                    context.read<StudentSearchCubit>().searchStudents(value);
                  },
                ),
                FilledButton(
                  onPressed: () {
                    context.read<StudentSearchCubit>().exportStudentsExcel();
                  },
                  child: Row(
                    children: [
                      Icon(
                        Icons.table_chart_outlined,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                      const SizedBox(width: 8),
                      const Text('إصدار تقرير بكل الطلاب'),
                    ],
                  ),
                ),
                FilledButton(
                  onPressed: () {
                    showAdaptiveDialog(
                      context: context,
                      builder: (builderContext) {
                        return CreateStudentDialog(
                          onSubmit: (student) {
                            context.read<StudentSearchCubit>().addStudent(
                              student,
                            );
                          },
                        );
                      },
                    );
                  },
                  child: const Text('إضافة طالب جديد'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<StudentSearchCubit, StudentSearchState>(
                builder: (context, state) {
                  if (state is StudentSearchLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is StudentSearchSuccess) {
                    return ListView.builder(
                      itemCount: state.students.length,
                      itemBuilder: (context, index) {
                        final student = state.students[index];
                        return ListTile(
                          onTap: () {
                            context.go('/', extra: student.studentId);
                          },
                          title: Text(student.name),
                          subtitle: Text(
                            'ID: ${student.studentId} | الرقم القومي: ${student.nationalId} | القسم: ${student.department.arabic} | المستوى: ${student.levelText}',
                          ),
                        );
                      },
                    );
                  } else if (state is StudentSearchError) {
                    return Center(child: Text(state.message));
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
