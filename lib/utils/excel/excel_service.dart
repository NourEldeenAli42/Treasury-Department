import 'dart:io';

import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';

class ExcelService {
  static Future<void> exportToExcel({
    required Excel excel,
    required String fileName,
  }) async {
    final suggestedName = '$fileName.xlsx';
    final location = await FilePicker.saveFile(
      dialogTitle: 'اختر مكان حفظ الملف',
      fileName: suggestedName,
      type: FileType.custom,
      allowedExtensions: ['xlsx'],
    );
    if (location == null) return;

    final fileBytes = excel.encode();
    if (fileBytes == null) return;
    // Ensure .xlsx extension even if the user removed it
    String savePath = location;
    if (!savePath.toLowerCase().endsWith('.xlsx')) {
      savePath = '$savePath.xlsx';
    }
    final outFile = File(savePath);
    await outFile.writeAsBytes(fileBytes, flush: true);
    // Open folder
    await Process.run('explorer', [outFile.parent.path]);
  }
}
