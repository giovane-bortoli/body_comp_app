/// Classe que centraliza todos os paths e names das rotas do app
/// Paths são usados para navegação e deep linking
/// Names são usados para referência e debugging
class AppRoutes {
  AppRoutes._();

  // ===== HOME =====
  static const String homePath = '/';
  static const String homeName = 'home';

  // ===== NEW ASSESSMENT =====
  static const String newAssessmentPath = '/new-assessment';
  static const String newAssessmentName = 'new-assessment';

  static const String skinFoldResultsPath = 'results';
  static const String skinFoldResultsName = 'skin-fold-results';

  static const String measuresPagePath = 'measures';
  static const String measuresPageName = 'measures-page';

  // ===== CONSULT ASSESSMENTS =====
  static const String consultAssessmentsPath = '/consult-assessments';
  static const String consultAssessmentsName = 'consult-assessments';
}
