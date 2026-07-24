import 'dart:io' as io;

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class DBConnector {
  static late final Database _db;
  static Future<void> initialize() async {
    // Init ffi loader if needed.
    sqfliteFfiInit();

    var databaseFactory = databaseFactoryFfi;
    final io.Directory appDocumentsDir =
        await getApplicationDocumentsDirectory();

    //Create path for database
    String dbPath = p.join(appDocumentsDir.path, "databases", "myDb.db");
    var db = await databaseFactory.openDatabase(dbPath);
    _db = db;
  }

  static Database get db => _db;

  static Future<void> temp() async {
    await _db.execute('''
DELETE FROM Students ;
''');
  }

  static Future<void> createTables(Database db) async {
    await db.delete('users');

    await db.execute('''
      CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    national_id INT UNIQUE NOT NULL,
    department VARCHAR(50) NOT NULL,
    level INT NOT NULL
);
    ''');
    await db.execute('''
      CREATE TABLE Semesters (
    semester_id INT PRIMARY KEY,
    semester_name VARCHAR(30) NOT NULL,    
    cost DECIMAL(10, 2) NOT NULL
);
    ''');

    await db.execute('''
      CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    semester_id INT NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (semester_id) REFERENCES Semesters(semester_id),
    CONSTRAINT unique_student_semester UNIQUE (student_id, semester_id)
);
    ''');
    await db.execute('''
      CREATE TABLE Services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    cost DECIMAL(10, 2) NOT NULL
);
    ''');

    await db.execute('''
      CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    amount_paid DECIMAL(10, 2) NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(50) NULL,
    confirmation_code VARCHAR(100),
    
    enrollment_id INT NULL,
    service_id INT NULL,
    
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id),
    
    
    CONSTRAINT chk_payment_purpose CHECK (
        (enrollment_id IS NOT NULL AND service_id IS NULL) OR 
        (enrollment_id IS NULL AND service_id IS NOT NULL)
    )
);
    ''');
  }
}
