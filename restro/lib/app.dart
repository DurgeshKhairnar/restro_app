
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:restro/core/routes/app_pages.dart';


class MyApp extends StatelessWidget {
  final String initailRoutes;
  const MyApp({super.key, required this.initailRoutes});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute:initailRoutes,
      getPages:AppPages.pages,
    );
  }
}