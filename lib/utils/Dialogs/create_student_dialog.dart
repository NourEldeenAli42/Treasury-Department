import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:treasury_department/controllers/student_search/bloc/student_search_bloc.dart';
import 'package:treasury_department/shared/enums/department.dart';
import 'package:treasury_department/utils/Data%20Models/student_data_model.dart';

class CreateStudentDialog extends StatefulWidget {
  final int studentId;
  final Student? student;
  const CreateStudentDialog({super.key, required this.studentId, this.student});

  @override
  State<CreateStudentDialog> createState() => _CreateStudentDialogState();
}

final _formKey = GlobalKey<FormState>();

class _CreateStudentDialogState extends State<CreateStudentDialog> {
  late final TextEditingController _idController;
  late final TextEditingController _nameController;
  late final TextEditingController _nationalIdController;
  String? _selectedDepartment = Department.values.first.arabic;
  int? _selectedLevel = 1;

  @override
  void initState() {
    _idController = TextEditingController(text: widget.studentId.toString());
    _nameController = TextEditingController(text: widget.student?.name);
    _nationalIdController = TextEditingController(
      text: widget.student?.nationalId.toString(),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.student != null ? 'تعديل بيانات الطالب' : 'إنشاء طالب جديد',
      ),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: .min,
          children: [
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    width: 200,
                    child: TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'الرجاء إدخال رقم الطالب';
                        }
                        return null;
                      },
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      controller: _idController,
                      decoration: const InputDecoration(
                        labelText: '(ID) رقم الطالب',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    maxLength: 14,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال الرقم القومي';
                      }
                      if (value.length != 14) {
                        return 'الرقم القومي يجب أن يكون 14 رقمًا';
                      }
                      return null;
                    },
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    controller: _nationalIdController,
                    decoration: const InputDecoration(
                      labelText: 'الرقم القومي',
                      border: OutlineInputBorder(),
                      counterText: '',
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),
            TextFormField(
              controller: _nameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'الرجاء إدخال اسم الطالب';
                }
                return null;
              },
              decoration: const InputDecoration(
                labelText: 'اسم الطالب',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                DropdownMenu<Department>(
                  selectOnly: true,
                  initialSelection: Department.dataScience,
                  dropdownMenuEntries: Department.values
                      .map((e) => DropdownMenuEntry(value: e, label: e.arabic))
                      .toList(),
                  onSelected: (value) {
                    setState(() {
                      _selectedDepartment = value?.arabic;
                    });
                  },
                ),
                DropdownMenu<int>(
                  selectOnly: true,
                  initialSelection: 1,
                  dropdownMenuEntries: List.generate(
                    4,
                    (index) => DropdownMenuEntry(
                      value: index + 1,
                      label: 'المستوى ${index + 1}',
                    ),
                  ),
                  onSelected: (value) {
                    setState(() {
                      _selectedLevel = value;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () {
                if (!_formKey.currentState!.validate()) {
                  return;
                }
                context.read<StudentSearchBloc>().add(
                  CreateStudentEvent(
                    studentId: int.parse(_idController.text),
                    name: _nameController.text,
                    nationalId: int.parse(_nationalIdController.text),
                    department: Department.values.firstWhere(
                      (e) => e.arabic == _selectedDepartment,
                    ),
                    level: _selectedLevel!,
                  ),
                );
                Navigator.of(context).pop();
              },
              child: Text(
                widget.student != null ? 'حفظ التعديلات' : 'إنشاء الطالب',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
