import 'package:excel/excel.dart';
import 'package:treasury_department/shared/enums/department.dart';
import 'package:treasury_department/utils/Data%20Models/student_data_model.dart';

class StudentsDataReport {
  static Future<Excel> generateReport(List<Student> studentsData) async {
    final Excel excel = Excel.createExcel();
    final Sheet allLevels = excel['كل الطلاب'];
    final Sheet levelOne = excel['المستوى الأول'];
    final Sheet levelTwo = excel['المستوى الثاني'];
    final Sheet levelThree = excel['المستوى الثالث'];
    final Sheet levelFour = excel['المستوى الرابع'];

    excel.delete('Sheet1'); // Remove the default sheet

    for (int i = 0; i < 5; i++) {
      levelOne.setColumnAutoFit(i);
      levelTwo.setColumnAutoFit(i);
      levelThree.setColumnAutoFit(i);
      levelFour.setColumnAutoFit(i);
      allLevels.setColumnAutoFit(i);
    }

    // Add headers
    final headers = [
      TextCellValue('الرقم الجامعي'),
      TextCellValue('الاسم'),
      TextCellValue('الرقم القومي'),
      TextCellValue('القسم'),
      TextCellValue('المستوى'),
    ];
    levelOne.appendRow(headers);
    levelTwo.appendRow(headers);
    levelThree.appendRow(headers);
    levelFour.appendRow(headers);
    allLevels.appendRow(headers);

    // Add data rows
    for (var student in studentsData) {
      switch (student.level) {
        case 1:
          levelOne.appendRow([
            TextCellValue(student.studentId.toString()),
            TextCellValue(student.name),
            TextCellValue(student.nationalId.toString()),
            TextCellValue(student.department.arabic),
            TextCellValue(student.levelText),
          ]);
          allLevels.appendRow([
            TextCellValue(student.studentId.toString()),
            TextCellValue(student.name),
            TextCellValue(student.nationalId.toString()),
            TextCellValue(student.department.arabic),
            TextCellValue(student.levelText),
          ]);
          break;
        case 2:
          levelTwo.appendRow([
            TextCellValue(student.studentId.toString()),
            TextCellValue(student.name),
            TextCellValue(student.nationalId.toString()),
            TextCellValue(student.department.arabic),
            TextCellValue(student.levelText),
          ]);
          allLevels.appendRow([
            TextCellValue(student.studentId.toString()),
            TextCellValue(student.name),
            TextCellValue(student.nationalId.toString()),
            TextCellValue(student.department.arabic),
            TextCellValue(student.levelText),
          ]);
          break;
        case 3:
          levelThree.appendRow([
            TextCellValue(student.studentId.toString()),
            TextCellValue(student.name),
            TextCellValue(student.nationalId.toString()),
            TextCellValue(student.department.arabic),
            TextCellValue(student.levelText),
          ]);
          allLevels.appendRow([
            TextCellValue(student.studentId.toString()),
            TextCellValue(student.name),
            TextCellValue(student.nationalId.toString()),
            TextCellValue(student.department.arabic),
            TextCellValue(student.levelText),
          ]);
          break;
        case 4:
          levelFour.appendRow([
            TextCellValue(student.studentId.toString()),
            TextCellValue(student.name),
            TextCellValue(student.nationalId.toString()),
            TextCellValue(student.department.arabic),
            TextCellValue(student.levelText),
          ]);
          allLevels.appendRow([
            TextCellValue(student.studentId.toString()),
            TextCellValue(student.name),
            TextCellValue(student.nationalId.toString()),
            TextCellValue(student.department.arabic),
            TextCellValue(student.levelText),
          ]);

          break;
      }
    }
    return excel;
  }
}
