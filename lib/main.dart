import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dizon_mprog/constants.dart';
import 'package:dizon_mprog/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return MaterialApp(
          title: appName,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: fbDarkPrimary,
            colorScheme: const ColorScheme.dark(
              primary: fbLightPrimary,
              surface: fbDarkPrimary,
            ),
          ),
          home: const HomeScreen(),
        );
      },
    );
  }
}