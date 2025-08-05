import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fox_jex_2024_ui/constants/app_color.dart';
import 'package:fox_jex_2024_ui/constants/app_device_size.dart';
import 'package:fox_jex_2024_ui/screen/otpScreen/otp_screen.dart';
import 'package:fox_jex_2024_ui/screen/signUpScreen/signup_bloc.dart';

import '../../constants/app_string.dart';
import '../../constants/my_flutter_app_icons.dart';
import '../../utils/utils.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _signUpBloc = SignUpBloc();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColor.colorWhite,
      body: _buildSignUpScreen(),
    );
  }

  Widget _buildSignUpScreen() {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          _buildBackBtd(),
          _buildWelcome(),
          SizedBox(
            height: deviceHeight * 0.01,
          ),
          _buildFoxJex(),
          SizedBox(
            height: deviceHeight * 0.03,
          ),
          _buildTextController(),
          SizedBox(
            height: deviceHeight * 0.03,
          ),
          _buildAgreeBtd(),
          SizedBox(
            height: deviceHeight * 0.02,
          ),
          _buildSignUpBtd(),
          SizedBox(height: deviceHeight * 0.02),
        ],
      ),
    );
  }

  Widget _buildBackBtd() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: deviceWidth * 0.05,
        vertical: deviceHeight * 0.03,
      ),
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
        },
        child: Image.asset(
          'assets/images/back_icon.png',
          width: deviceWidth * 0.06,
          fit: BoxFit.fill,
        ),
      ),
    );
  }

  Widget _buildWelcome() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: deviceWidth * 0.05,
      ),
      child: Text(
        AppString.getStarted,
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

  Widget _buildTextController() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: deviceWidth * 0.05,
          ),
          child: TextFormField(
            controller: _signUpBloc.mobileController,
            textAlignVertical: TextAlignVertical.center,
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            decoration: InputDecoration(
                contentPadding: EdgeInsetsDirectional.only(
                  start: deviceWidth * 0.12,
                  end: deviceWidth * 0.05,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    deviceAverageSize * 0.029,
                  ),
                  borderSide: BorderSide(
                    color: AppColor.colorBlack,
                  ),
                ),
                labelStyle: TextStyle(
                  color: AppColor.colorGrey,
                  fontFamily: 'urbanist_base',
                ),
                labelText: AppString.mobileHint,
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
                      color: AppColor.colorGrey,
                    ),
                    SizedBox(
                      width: deviceWidth * 0.04,
                    ),
                    Text(
                      '+91-',
                      style: TextStyle(
                        fontSize: deviceAverageSize * 0.025,
                        fontFamily: 'urbanist_base',
                      ),
                    ),
                  ],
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
        ),
        SizedBox(
          height: deviceHeight * 0.023,
        ),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: deviceWidth * 0.05,
          ),
          child: TextFormField(
            controller: _signUpBloc.nameController,
            textAlignVertical: TextAlignVertical.center,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
                contentPadding: EdgeInsetsDirectional.only(
                  start: deviceWidth * 0.12,
                  end: deviceWidth * 0.05,
                ),
                focusColor: AppColor.colorBlack,
                fillColor: AppColor.colorGreen,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    deviceAverageSize * 0.029,
                  ),
                  borderSide: BorderSide(
                    color: AppColor.colorBlack,
                  ),
                ),
                labelStyle: TextStyle(
                  color: AppColor.colorGrey,
                  fontFamily: 'urbanist_base',
                ),
                labelText: AppString.fullName,
                prefixIcon: Icon(
                  Icons.person_outline_rounded,
                  color: AppColor.colorGrey,
                  size: deviceAverageSize * 0.035,
                ),
                prefixStyle: TextStyle(
                  color: AppColor.colorBlack,
                  fontFamily: 'urbanist_base',
                ),
                prefixIconColor: WidgetStateColor.resolveWith(
                  (Set<WidgetState> states) {
                    if (states.contains(WidgetState.focused)) {
                      return AppColor.colorBlack;
                    }
                    return Colors.grey;
                  },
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
        ),
        SizedBox(
          height: deviceHeight * 0.023,
        ),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: deviceWidth * 0.05,
          ),
          child: TextFormField(
            controller: _signUpBloc.addressController,
            textAlignVertical: TextAlignVertical.center,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
                contentPadding: EdgeInsetsDirectional.only(
                  start: deviceWidth * 0.12,
                  end: deviceWidth * 0.05,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    deviceAverageSize * 0.029,
                  ),
                  borderSide: BorderSide(
                    color: AppColor.colorBlack,
                  ),
                ),
                labelStyle: TextStyle(
                  color: AppColor.colorGrey,
                  fontFamily: 'urbanist_base',
                ),
                labelText: AppString.email,
                prefixIcon: Icon(
                  Icons.email_outlined,
                  size: deviceAverageSize * 0.035,
                  color: AppColor.colorGrey,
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
        ),
        SizedBox(
          height: deviceHeight * 0.023,
        ),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: deviceWidth * 0.05,
          ),
          child: TextFormField(
            controller: _signUpBloc.refCodeController,
            textAlignVertical: TextAlignVertical.center,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              contentPadding: EdgeInsetsDirectional.only(
                start: deviceWidth * 0.12,
                end: deviceWidth * 0.05,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  deviceAverageSize * 0.029,
                ),
                borderSide: BorderSide(
                  color: AppColor.colorBlack,
                ),
              ),
              labelStyle: TextStyle(
                color: AppColor.colorGrey,
                fontFamily: 'urbanist_base',
              ),
              labelText: AppString.refCode,
              prefixIcon: Icon(
                MyFlutterApp.referral_code_icon,
                size: deviceAverageSize * 0.035,
                color: AppColor.colorGrey,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  deviceAverageSize * 0.029,
                ),
                borderSide: BorderSide(
                  color: AppColor.colorBlack,
                  width: 2.0,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAgreeBtd() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      children: [
        StreamBuilder(
            stream: _signUpBloc.isCheckSubject.stream,
            builder: (context, asyncSnapshot) {
              return Padding(
                padding: EdgeInsetsDirectional.only(start: deviceWidth * 0.03, end: deviceWidth * 0.01),
                child: Transform.scale(
                  scale: 1.5,
                  child: Checkbox(
                    checkColor: AppColor.colorWhite,
                    activeColor: AppColor.colorGreen,
                    value: asyncSnapshot.data,
                    side: BorderSide(width: 1),
                    onChanged: (value) {
                      _signUpBloc.changeAgree(value);
                    },
                  ),
                ),
              );
            }),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                AppString.agreeTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColor.colorBlack,
                  fontSize: 16,
                  fontFamily: 'urbanist_base',
                ),
              ),
              InkWell(
                onTap: () {
                  _signUpBloc
                      .launchTermAndCondition('https://staging-fox-jek.startuptrinity.com/support-pages/en/0/terms-condition');
                },
                child: Text(
                  AppString.terms,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'urbanist_base',
                    color: AppColor.colorGreen,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColor.colorGreen,
                    decorationStyle: TextDecorationStyle.solid,
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildSignUpBtd() {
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
              navigateToPush(context, OtpScreen());
            },
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(vertical: deviceHeight * 0.01),
              child: Text(
                AppString.signUp,
                style: TextStyle(
                  fontFamily: 'urbanist_base',
                  fontSize: 18,
                  color: AppColor.colorWhite,
                  fontWeight: FontWeight.normal,
                ),
              ),
            )),
      ),
    );
  }
}
