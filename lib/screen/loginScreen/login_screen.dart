import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fox_jex_2024_ui/screen/loginScreen/login_bloc.dart';
import 'package:fox_jex_2024_ui/screen/signUpScreen/signup_screen.dart';
import 'package:fox_jex_2024_ui/utils/utils.dart';

import '../../constants/app_color.dart';
import '../../constants/app_device_size.dart';
import '../../constants/app_string.dart';
import '../../constants/my_flutter_app_icons.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _loginBloc = LoginBloc();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.colorWhite,
      body: _buildLoginScreen(),
    );
  }

  Widget _buildLoginScreen() {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            _buildSkip(),
            _buildImage(),
            SizedBox(
              height: deviceHeight * 0.05,
            ),
            _buildWelcome(),
            SizedBox(
              height: deviceHeight * 0.01,
            ),
            _buildFoxJex(),
            SizedBox(
              height: deviceHeight * 0.03,
            ),
            _buildMobileController(),
            SizedBox(
              height: deviceHeight * 0.03,
            ),
            _buildLoginBtd(),
            SizedBox(
              height: deviceHeight * 0.025,
            ),
            _buildLoginWith(),
            _buildBtdLoginWith(),
          ],
        ),
      ),
    );
  }

  Widget _buildSkip() {
    return Align(
      alignment: AlignmentDirectional.topEnd,
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: deviceWidth * 0.05,
          vertical: deviceHeight * 0.02,
        ),
        child: Text(
          AppString.skip,
          style: TextStyle(
            fontFamily: 'urbanist_base',
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: AppColor.colorBlack,
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    return Align(
      alignment: AlignmentDirectional.center,
      child: Image.asset(
        'assets/images/login_screen_logo.png',
        fit: BoxFit.fill,
        width: deviceHeight * 0.15,
      ),
    );
  }

  Widget _buildWelcome() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: deviceWidth * 0.05,
      ),
      child: Text(
        AppString.welcome,
        style: TextStyle(
          fontFamily: 'urbanist_base',
          fontSize: 25,
          color: AppColor.colorBlack,
        ),
      ),
    );
  }

  Widget _buildFoxJex() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: deviceWidth * 0.05,
      ),
      child: Text(
        AppString.foxJek,
        style: TextStyle(
          fontFamily: 'urbanist_base',
          fontSize: deviceAverageSize * 0.06,
          fontWeight: FontWeight.bold,
          color: AppColor.colorGreen,
        ),
      ),
    );
  }

  Widget _buildMobileController() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: deviceWidth * 0.05,
      ),
      child: TextFormField(
        controller: _loginBloc.mobileController,
        textAlignVertical: TextAlignVertical.center,
        keyboardType: TextInputType.phone,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(10),
        ],
        decoration: InputDecoration(
            contentPadding: EdgeInsetsDirectional.only(start: deviceWidth * 0.12, end: deviceWidth * 0.05),
            prefixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: deviceWidth * 0.04,
                ),
                Icon(
                  MyFlutterApp.vector,
                  size: deviceAverageSize * 0.03,
                ),
                SizedBox(
                  width: deviceWidth * 0.04,
                ),
                Text(
                  '+91',
                  style: TextStyle(
                    fontSize: deviceAverageSize * 0.025,
                    fontFamily: 'urbanist_base',
                  ),
                ),
                Icon(
                  Icons.arrow_drop_down_sharp,
                  size: deviceAverageSize * 0.03,
                ),
                SizedBox(
                  height: deviceHeight * 0.02,
                  child: VerticalDivider(
                    width: 2,
                  ),
                ),
                SizedBox(
                  width: deviceWidth * 0.01,
                )
              ],
            ),
            hintText: AppString.mobileHint,
            hintStyle: TextStyle(
              color: AppColor.colorBlack.withValues(alpha: 0.5),
              fontFamily: 'urbanist_base',
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                deviceAverageSize * 0.029,
              ),
              borderSide: BorderSide(
                color: AppColor.colorBlack,
                width: 2.0,
              ),
            )),
      ),
    );
  }

  Widget _buildLoginBtd() {
    return SizedBox(
      width: deviceWidth,
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.05),
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.colorGreen,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusDirectional.circular(deviceAverageSize * 0.025),
              ),
            ),
            onPressed: () {
              navigateToPush(context, SignupScreen());
            },
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(vertical: deviceHeight * 0.01),
              child: Text(
                AppString.login,
                style: TextStyle(
                  fontSize: 18,
                  color: AppColor.colorWhite,
                  fontWeight: FontWeight.normal,
                  fontFamily: 'urbanist_base',
                ),
              ),
            )),
      ),
    );
  }

  Widget _buildLoginWith() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.06),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            flex: 1,
            child: Divider(
              color: AppColor.colorGrey,
              height: 0.4,
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.03),
            child: Text(
              AppString.orLogin,
              style: TextStyle(
                fontSize: deviceAverageSize * 0.025,
                color: AppColor.colorGrey,
                fontFamily: 'urbanist_base',
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Divider(
              color: AppColor.colorGrey,
              height: 0.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBtdLoginWith() {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: deviceHeight * 0.02,
          ),
          SizedBox(
            width: deviceWidth,
            height: deviceHeight * 0.05,
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.05),
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.colorWhite,
                    foregroundColor: AppColor.colorWhite,
                    side: BorderSide(color: AppColor.colorGrey, width: 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusDirectional.circular(
                        deviceAverageSize * 0.05,
                      ),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Flexible(
                        flex: 1,
                        child: Image.asset(
                          'assets/images/fingure_icon.png',
                          width: deviceWidth * 0.055,
                          height: deviceHeight * 0.025,
                          fit: BoxFit.fill,
                        ),
                      ),
                      SizedBox(
                        width: deviceWidth * 0.04,
                      ),
                      Flexible(
                        flex: 3,
                        child: Text(
                          AppString.loginWithFace,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'urbanist_base',
                            fontSize: deviceAverageSize * 0.025,
                            color: AppColor.colorBlack,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  )),
            ),
          ),
          SizedBox(
            height: deviceHeight * 0.02,
          ),
          SizedBox(
            width: deviceWidth,
            height: deviceHeight * 0.05,
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.05),
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.colorWhite,
                    foregroundColor: AppColor.colorWhite,
                    side: BorderSide(color: AppColor.colorGrey, width: 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusDirectional.circular(deviceAverageSize * 0.05),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Flexible(
                        flex: 1,
                        child: Image.asset(
                          'assets/images/google.png',
                          width: deviceWidth * 0.055,
                          height: deviceHeight * 0.025,
                          fit: BoxFit.fill,
                        ),
                      ),
                      SizedBox(
                        width: deviceWidth * 0.04,
                      ),
                      Flexible(
                        flex: 3,
                        child: Text(
                          AppString.loginWithGoogle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: deviceAverageSize * 0.025,
                            color: AppColor.colorBlack,
                            fontWeight: FontWeight.normal,
                            fontFamily: 'urbanist_base',
                          ),
                        ),
                      ),
                    ],
                  )),
            ),
          ),
          SizedBox(
            height: deviceHeight * 0.02,
          ),
          SizedBox(
            width: deviceWidth,
            height: deviceHeight * 0.05,
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.05),
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.colorWhite,
                    foregroundColor: AppColor.colorWhite,
                    side: BorderSide(color: AppColor.colorGrey, width: 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusDirectional.circular(deviceAverageSize * 0.05),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Flexible(
                        flex: 1,
                        child: Image.asset(
                          'assets/images/facebook.png',
                          width: deviceWidth * 0.055,
                          height: deviceHeight * 0.025,
                          fit: BoxFit.fill,
                        ),
                      ),
                      SizedBox(
                        width: deviceWidth * 0.04,
                      ),
                      Flexible(
                        flex: 3,
                        child: Text(
                          AppString.loginWithFacebook,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'urbanist_base',
                            fontSize: deviceAverageSize * 0.025,
                            color: AppColor.colorBlack,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  )),
            ),
          ),
          SizedBox(
            height: deviceHeight * 0.02,
          ),
          SizedBox(
            width: deviceWidth,
            height: deviceHeight * 0.05,
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.05),
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.colorWhite,
                    foregroundColor: AppColor.colorWhite,
                    side: BorderSide(color: AppColor.colorGrey, width: 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusDirectional.circular(deviceAverageSize * 0.05),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Flexible(
                        flex: 1,
                        child: Image.asset(
                          'assets/images/apple_icon.png',
                          width: deviceWidth * 0.05,
                          height: deviceHeight * 0.025,
                          fit: BoxFit.fill,
                        ),
                      ),
                      SizedBox(
                        width: deviceWidth * 0.04,
                      ),
                      Flexible(
                        flex: 3,
                        child: Text(
                          AppString.loginWithApple,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'urbanist_base',
                            fontSize: deviceAverageSize * 0.025,
                            color: AppColor.colorBlack,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  )),
            ),
          ),
          SizedBox(
            height: deviceHeight * 0.015,
          ),
        ],
      ),
    );
  }
}
