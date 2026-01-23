import 'package:go_router/go_router.dart';

/// Interface base para módulos de rotas usando go_router
/// Cada feature deve implementar esta interface para registrar suas rotas
abstract class RouteModule {
  /// Retorna a lista de rotas do módulo
  /// Cada módulo define suas próprias GoRoute com paths e builders
  List<RouteBase> getRoutes();
}
