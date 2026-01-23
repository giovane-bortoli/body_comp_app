import 'package:body_comp_app/core/routes/app_routes.dart';
import 'package:body_comp_app/core/routes/route_module.dart';
import 'package:body_comp_app/home.dart';
import 'package:body_comp_app/modules/new_assessment/new_assessment_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Gerenciador central de rotas usando go_router
/// Consolida todas as rotas de todos os módulos
class RouteManager {
  RouteManager._();

  /// Lista de módulos de rotas registrados
  static final List<RouteModule> _modules = [
    NewAssessmentRoutes(),
  ];

  /// Instância singleton do GoRouter
  static final GoRouter router = GoRouter(
    debugLogDiagnostics: true,
    initialLocation: AppRoutes.homePath,
    routes: _buildRoutes(),
    errorBuilder: (context, state) => _ErrorPage(error: state.error.toString()),
  );

  /// Constrói a lista completa de rotas
  static List<RouteBase> _buildRoutes() {
    final routes = <RouteBase>[
      // Rota principal - Home
      GoRoute(
        path: AppRoutes.homePath,
        name: AppRoutes.homeName,
        builder: (context, state) => const MyHomePage(title: 'Body Comp'),
      ),
    ];

    // Adiciona rotas de cada módulo
    for (final module in _modules) {
      routes.addAll(module.getRoutes());
    }

    return routes;
  }
}

/// Página de erro 404
class _ErrorPage extends StatelessWidget {
  final String error;
  
  const _ErrorPage({required this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Erro 404')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'Página não encontrada',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              style: const TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(AppRoutes.homePath),
              child: const Text('Voltar para Home'),
            ),
          ],
        ),
      ),
    );
  }
}
