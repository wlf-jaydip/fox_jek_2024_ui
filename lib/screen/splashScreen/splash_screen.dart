import 'package:flutter/material.dart';

import '../../constants/app_device_size.dart';
import '../../constants/app_string.dart';
import '../../utils/utils.dart';
import '../onBoardingScreen/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    moveToNextScreen();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _buildSplashScreen());
  }

  Widget _buildSplashScreen() {
    return Container(
      width: deviceWidth,
      height: deviceHeight,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/splash_bg.png'),
          fit: BoxFit.fitHeight,
        ),
      ),
      child: Stack(
        children: [
          Center(
            child: Image.asset(
              'assets/images/splash_logo.png',
              width: deviceWidth * 0.45,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(
            height: deviceHeight * 0.3,
          ),
          Align(
            alignment: AlignmentDirectional.bottomCenter,
            child: Padding(
                padding: EdgeInsetsDirectional.symmetric(vertical: deviceHeight * 0.07),
                child: Text(
                  AppString.version,
                  style: TextStyle(
                    fontFamily: 'urbanist_base',
                    fontSize: deviceAverageSize * 0.03,
                    fontWeight: FontWeight.w400,
                  ),
                )),
          ),
        ],
      ),
    );
  }

  moveToNextScreen() {
    Future.delayed(Duration(seconds: 3), () {
      if (!mounted) return;
      navigateToPush(context, OnBoardingScreen());
    });
  }
}
