import 'package:body_comp_app/core/routes/app_routes.dart';
import 'package:body_comp_app/core/routes/route_manager.dart';

import 'package:body_comp_app/shared/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Body Comp App',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.system,
          initialRoute: AppRoutes.home,
          routes: RouteManager.getRoutes(),
          onGenerateRoute: RouteManager.onGenerateRoute,
          onUnknownRoute: RouteManager.onUnknownRoute,
        );
      },
    );
  }
}
