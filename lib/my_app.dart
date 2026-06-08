import 'package:flutter/material.dart';
import 'package:flutter_application_1/bindings/bindings.dart';
import 'package:flutter_application_1/feature/authentication/screens/login/login.dart';
import 'package:flutter_application_1/routing/routes.dart';

import 'package:flutter_application_1/utits/them/theme.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      initialBinding: UBindings(),
      theme: UAppTheme.lightTheme,
      home: const LoginScreen(),
      getPages: Routes.getPages,
      darkTheme: UAppTheme.darkTheme,
      themeMode: ThemeMode.system,
    );
  }
}
