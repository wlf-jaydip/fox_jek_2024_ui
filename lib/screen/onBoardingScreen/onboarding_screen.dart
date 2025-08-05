import 'package:flutter/material.dart';

import '../../constants/app_color.dart';
import '../../constants/app_device_size.dart';
import '../../constants/app_string.dart';
import '../../utils/utils.dart';
import '../loginScreen/login_screen.dart';
import 'onboarding_Bloc.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  /// Declare Object of Bloc
  final _onBoardingBloc = OnBoardingBloc();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.colorWhite,
      body: _buildOnBoardingScreen(),
    );
  }

  /// this widget used to build onboarding screen
  Widget _buildOnBoardingScreen() {
    return SafeArea(
      child: Container(
        width: deviceWidth,
        height: deviceHeight,
        decoration: BoxDecoration(
          image: DecorationImage(
            alignment: AlignmentDirectional.topCenter,
            image: AssetImage('assets/images/on_boarding_bg.png'),
            fit: BoxFit.contain,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: deviceHeight * 0.025),
            _buildOnBoardingLogo(),
            _buildOnBoardingImage(),
            SizedBox(height: deviceHeight * 0.025),
            _buildAnimationDots(),
            SizedBox(height: deviceHeight * 0.04),
            _buildNextButton(),
            SizedBox(height: deviceHeight * 0.02),
          ],
        ),
      ),
    );
  }

  /// this widget used to build Logo of onboarding screen
  Widget _buildOnBoardingLogo() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        vertical: deviceHeight * 0.04,
      ),
      child: Image.asset(
        'assets/images/on_boarding_logo.png',
        width: deviceAverageSize * 0.32,
      ),
    );
  }

  /// this widget used to build Images and contents of onboarding screen
  Widget _buildOnBoardingImage() {
    return Expanded(
      child: StreamBuilder(
        stream: _onBoardingBloc.currentIndex.stream,
        builder: (context, currentSnapshot) {
          return PageView.builder(
            controller: _onBoardingBloc.pageController,
            itemCount: _onBoardingBloc.onBoardingImageList.length,
            onPageChanged: (index) {
              _onBoardingBloc.setIndexOfImage(index);
            },
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Expanded(
                    child: Image.asset(
                      width: deviceWidth * 0.6,
                      '${_onBoardingBloc.onBoardingImageList[index]['image']}',
                      fit: BoxFit.fill,
                    ),
                  ),
                  SizedBox(height: deviceHeight * 0.05),
                  Text(
                    '${_onBoardingBloc.onBoardingImageList[index]['title']}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: deviceAverageSize * 0.03,
                      fontWeight: FontWeight.normal,
                      fontFamily: 'urbanist_base',
                      color: AppColor.colorGreen,
                    ),
                  ),
                  SizedBox(height: deviceHeight * 0.02),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.1),
                    child: Text(
                      '${_onBoardingBloc.onBoardingImageList[index]['contents']}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'urbanist_base',
                        fontSize: deviceAverageSize * 0.02,
                        color: AppColor.colorBlack.withValues(alpha: 0.6),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  /// this widget used to build Animation Dots of onboarding screen
  Widget _buildAnimationDots() {
    return StreamBuilder(
      stream: _onBoardingBloc.currentIndex.stream,
      builder: (context, snapshot) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _onBoardingBloc.onBoardingImageList.length,
            (index) => AnimatedContainer(
              duration: Duration(milliseconds: 300),
              width: index == snapshot.data ? deviceWidth * 0.11 : deviceWidth * 0.025,
              height: deviceWidth * 0.025,
              margin: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.01),
              decoration: BoxDecoration(
                color: index == snapshot.data ? AppColor.colorGreen : AppColor.colorBlack.withValues(alpha: 0.2),
                borderRadius: BorderRadiusDirectional.circular(deviceAverageSize * 0.02),
              ),
            ),
          ),
        );
      },
    );
  }

  /// this widget used to build Next Button of onboarding screen
  Widget _buildNextButton() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.04),
      child: Row(
        children: [
          Expanded(
            child: TextButton(
              onPressed: () {},
              child: Padding(
                padding: EdgeInsetsDirectional.symmetric(vertical: deviceHeight * 0.01),
                child: Text(
                  AppString.skip,
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'urbanist_base',
                    fontWeight: FontWeight.w500,
                    color: AppColor.colorGreen,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: deviceWidth * 0.04),
          Expanded(
            child: StreamBuilder(
              stream: _onBoardingBloc.currentIndex.stream,
              builder: (context, snapshot) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.colorGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusDirectional.circular(deviceAverageSize * 0.025),
                    ),
                  ),
                  onPressed: () {
                    if (snapshot.data == 2) {
                      navigateToPushReplacement(context, LoginScreen());
                    } else {
                      _onBoardingBloc.pageController.nextPage(
                        duration: Duration(milliseconds: 500),
                        curve: Curves.easeOut,
                      );
                    }
                  },
                  child: Padding(
                    padding: EdgeInsetsDirectional.symmetric(vertical: deviceHeight * 0.01),
                    child: Text(
                      textAlign: TextAlign.center,
                      snapshot.data == 2 ? AppString.finish : AppString.next,
                      style: TextStyle(
                        fontFamily: 'urbanist_base',
                        fontSize: 16,
                        color: AppColor.colorWhite,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
