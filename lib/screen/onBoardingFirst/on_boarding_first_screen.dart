import 'package:flutter/material.dart';
import 'package:fox_jex_2024_ui/constants/app_color.dart';
import 'package:fox_jex_2024_ui/constants/app_string.dart';

import '../../constants/app_device_size.dart';

class OnBoardingFirstScreen extends StatefulWidget {
  const OnBoardingFirstScreen({super.key});

  @override
  State<OnBoardingFirstScreen> createState() => _OnBoardingFirstScreenState();
}

class _OnBoardingFirstScreenState extends State<OnBoardingFirstScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: AppColor.colorWhite, body: _buildOnBoardingFirstScreen());
  }

  Widget _buildOnBoardingFirstScreen() {
    return Container(
      width: deviceWidth,
      height: deviceHeight,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage('assets/images/onBoardingBg.png'), fit: BoxFit.fitHeight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: deviceHeight * 0.08),
          Image.asset('assets/images/on_boarding_logo.png', fit: BoxFit.fitWidth, width: deviceWidth * 0.55),
          SizedBox(height: deviceHeight * 0.044),
          Image.asset(
            'assets/images/introduction_slider_1_image.png',
            fit: BoxFit.fill,
            height: deviceHeight * 0.45,
            width: deviceWidth * 0.55,
          ),
          SizedBox(height: deviceHeight * 0.044),
          Text(
            AppString.onBoardingTitle,
            style: TextStyle(fontSize: deviceAverageHeight * 0.03, color: AppColor.colorGreen, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: deviceHeight * 0.02),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.1),
            child: Text(
              AppString.onBoardingContents,
              style: TextStyle(fontSize: deviceAverageHeight * 0.02, color: AppColor.colorBlack, fontWeight: FontWeight.w200),
            ),
          ),
        ],
      ),
    );
  }
}
