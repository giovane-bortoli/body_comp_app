import 'package:body_comp_app/core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Helper class para navegação usando go_router
/// Fornece métodos type-safe e convenientes para navegação
class Navigation {
  Navigation._();

  // ===== MÉTODOS BÁSICOS =====

  /// Navega para uma rota usando path
  static void go(BuildContext context, String path, {Object? extra}) {
    context.go(path, extra: extra);
  }

  /// Navega para uma rota usando name
  static void goNamed(
    BuildContext context,
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    context.goNamed(name, pathParameters: pathParameters, queryParameters: queryParameters, extra: extra);
  }

  /// Push uma nova rota (mantém histórico)
  static void push(BuildContext context, String path, {Object? extra}) {
    context.push(path, extra: extra);
  }

  /// Push usando name (mantém histórico)
  static void pushNamed(
    BuildContext context,
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    context.pushNamed(name, pathParameters: pathParameters, queryParameters: queryParameters, extra: extra);
  }

  /// Volta para a tela anterior
  static void pop<T>(BuildContext context, [T? result]) {
    context.pop(result);
  }

  /// Verifica se pode voltar
  static bool canPop(BuildContext context) {
    return context.canPop();
  }

  /// Replace atual rota com nova
  static void pushReplacement(BuildContext context, String path, {Object? extra}) {
    context.pushReplacement(path, extra: extra);
  }

  /// Replace usando name
  static void pushReplacementNamed(
    BuildContext context,
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    context.pushReplacementNamed(name, pathParameters: pathParameters, queryParameters: queryParameters, extra: extra);
  }

  // ===== MÉTODOS ESPECÍFICOS DO APP =====

  /// Navega para Home
  static void toHome(BuildContext context) {
    context.go(AppRoutes.homePath);
  }

  /// Navega para New Assessment
  static void toNewAssessment(BuildContext context) {
    context.goNamed(AppRoutes.newAssessmentName);
  }
}

/// Extension methods para facilitar navegação diretamente do context
extension NavigationExtension on BuildContext {
  // ===== MÉTODOS GENÉRICOS =====

  void goTo(String path, {Object? extra}) => Navigation.go(this, path, extra: extra);

  void goToNamed(
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    Navigation.goNamed(this, name, pathParameters: pathParameters, queryParameters: queryParameters, extra: extra);
  }

  void pushTo(String path, {Object? extra}) => Navigation.push(this, path, extra: extra);

  void pushToNamed(
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    Navigation.pushNamed(this, name, pathParameters: pathParameters, queryParameters: queryParameters, extra: extra);
  }

  void popPage<T>([T? result]) => Navigation.pop<T>(this, result);

  bool get canPopPage => Navigation.canPop(this);

  // ===== MÉTODOS ESPECÍFICOS =====

  void toHome() => Navigation.toHome(this);
}
