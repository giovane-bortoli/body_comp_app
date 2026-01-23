import 'package:body_comp_app/core/routes/app_routes.dart';
import 'package:body_comp_app/core/routes/route_module.dart';
import 'package:body_comp_app/modules/new_assessment/domain/models/skin_fold_result_model.dart';
import 'package:body_comp_app/modules/new_assessment/presentation/pages/measures_page.dart';
import 'package:body_comp_app/modules/new_assessment/presentation/pages/skin_fold_page.dart';
import 'package:body_comp_app/modules/new_assessment/presentation/pages/skin_fold_results_page.dart';
import 'package:go_router/go_router.dart';

/// Módulo de rotas para New Assessment
class NewAssessmentRoutes implements RouteModule {
  @override
  List<RouteBase> getRoutes() {
    return [
      GoRoute(
        path: AppRoutes.newAssessmentPath,
        name: AppRoutes.newAssessmentName,
        builder: (context, state) => const SkinFoldPage(),
        routes: [
          GoRoute(
            path: AppRoutes.skinFoldResultsPath,
            name: AppRoutes.skinFoldResultsName,
            builder: (context, state) {
              final resultsData = state.extra as SkinFoldResultModel;
              return SkinFoldResultsPage(resultsData: resultsData);
            },
          ),
          GoRoute(
            path: AppRoutes.measuresPagePath,
            name: AppRoutes.measuresPageName,
            builder: (context, state) => const MeasuresPage(),
          ),
        ],
      ),
    ];
  }
}
