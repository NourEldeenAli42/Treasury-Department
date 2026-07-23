enum Department 
{ dataScience, ai, cyberSecurity, media, healthCare, businessAnalytics
}
extension DepartmentExtension on Department {
  String get arabic {
    switch (this) {
      case Department.dataScience:
        return 'علوم البيانات';
      case Department.ai:
        return 'الذكاء الاصطناعي';
      case Department.cyberSecurity:
        return 'الأمن السيبراني';
      case Department.media:
        return 'الوسائط الإعلامية';
      case Department.healthCare:
        return 'الرعاية الصحية';
      case Department.businessAnalytics:
        return 'تحليلات الأعمال';
    }
  }
}