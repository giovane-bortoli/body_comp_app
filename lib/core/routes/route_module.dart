import 'package:flutter/material.dart';

abstract class RouteModule {
  Map<String, WidgetBuilder> getRouters();

  Route<dynamic>? onGenerateRoute(RouteSettings settings) => null;
}
