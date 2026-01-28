
import 'package:flutter/material.dart';
import 'package:medica/screens/splash_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



void main() {
  runApp(const MedicaApp());
}

class MedicaApp extends StatelessWidget {
  const MedicaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home:SplashScreen()
      ),
    );
  }
}
