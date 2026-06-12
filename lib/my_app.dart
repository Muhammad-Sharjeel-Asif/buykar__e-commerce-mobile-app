import 'package:buykar/config/routes/app_routes.dart';
import 'package:buykar/config/routes/router_names.dart';
import 'package:buykar/features/utils/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: BThemes.lightTheme,
      darkTheme: BThemes.darkTheme,

      initialRoute: BRouteNames.initialRoute,
      getPages: BAppRoutes.pages,
    );
  }
}
