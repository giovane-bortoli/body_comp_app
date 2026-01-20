import 'package:body_comp_app/app_widget.dart';
import 'package:body_comp_app/core/di/service_locator.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ServiceLocator.init();
  runApp(const AppWidget());
}
