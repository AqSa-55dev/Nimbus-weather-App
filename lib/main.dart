import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_storage/get_storage.dart';
import 'package:nimbus_weather_app/view/screens/auth/login_screen.dart';
import 'package:nimbus_weather_app/view/screens/auth/signup_screen.dart';
import 'package:nimbus_weather_app/view/screens/main_screens/bottom_nav_home.dart';
import 'package:nimbus_weather_app/view/screens/main_screens/bottom_nav_screens/city_detail_screen.dart';
import 'package:nimbus_weather_app/view/screens/main_screens/bottom_nav_screens/explore_screen.dart';
import 'package:nimbus_weather_app/view/screens/main_screens/bottom_nav_screens/favorites_screen.dart';
import 'package:nimbus_weather_app/view/splash/splash_view.dart';

import 'controller/auth_controller.dart';
Future <void> main() async {
  await GetStorage.init();
  Get.put(AuthController(),permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_ , child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'First Method',
          // You can use the library anywhere in the app even in theme
          theme: ThemeData(
            primarySwatch: Colors.blue,
            textTheme: Typography.englishLike2018.apply(fontSizeFactor: 1.sp),
          ),
          home: const LoginScreen(),
        );
      },
    );
  }
}


