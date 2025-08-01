import 'package:flutter/material.dart';
import 'package:fox_jex_2024_ui/constants/app_device_size.dart';
import 'package:fox_jex_2024_ui/screen/splashScreen/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      builder: (context, child) {
        deviceWidth = MediaQuery.sizeOf(context).width;
        deviceHeight = MediaQuery.sizeOf(context).height;
        deviceAverageHeight = (deviceWidth + deviceHeight) / 2;
        return child!;
      },
      home: SplashScreen(),
    );
  }
}
