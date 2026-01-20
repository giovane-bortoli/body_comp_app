class AppRoutes {
  AppRoutes._();

  // ===== ROTAS PRINCIPAIS =====

  static const String home = '/';
  static const String newAssessment = '/new-assessment';
  static const String consultAssessments = '/consult-assessments';

  static List<String> get allRoutes => [home, newAssessment, consultAssessments];
}
