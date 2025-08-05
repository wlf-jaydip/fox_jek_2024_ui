import 'package:flutter/material.dart';
import 'package:fox_jex_2024_ui/screen/landingScreen/landing_screen.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

import '../../constants/app_color.dart';
import '../../constants/app_device_size.dart';
import '../../constants/app_string.dart';
import '../../utils/utils.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.colorWhite,
      body: _buildOtpScreen(),
    );
  }

  Widget _buildOtpScreen() {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          _buildBackBtd(),
          _buildSendOtp(),
          SizedBox(
            height: deviceHeight * 0.01,
          ),
          _buildMobileNo(),
          SizedBox(
            height: deviceHeight * 0.03,
          ),
          _buildOptTextField(),
          SizedBox(
            height: deviceHeight * 0.055,
          ),
          _buildVerifyBtd(),
          SizedBox(
            height: deviceHeight * 0.028,
          ),
          _buildOtpContents(),
          SizedBox(
            height: deviceHeight * 0.028,
          ),
          _buildNotReceivedCode(),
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

  Widget _buildSendOtp() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: deviceWidth * 0.05,
      ),
      child: Text(
        AppString.sendOtp,
        style: TextStyle(
          fontFamily: 'urbanist_base',
          fontSize: 25,
          color: AppColor.colorBlack,
        ),
      ),
    );
  }

  Widget _buildMobileNo() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: deviceWidth * 0.05,
      ),
      child: Text(
        AppString.mobileNumber,
        style: TextStyle(
          fontFamily: 'urbanist_base',
          fontSize: deviceAverageSize * 0.05,
          fontWeight: FontWeight.w400,
          color: AppColor.colorGreen,
        ),
      ),
    );
  }

  Widget _buildOptTextField() {
    return OtpPinField(
      autoFillEnable: true,
      textInputAction: TextInputAction.done,
      onSubmit: (text) {
        debugPrint('Entered pin is $text');
      },
      onChange: (text) {
        debugPrint('Enter on change pin is $text');
      },
      otpPinFieldDecoration: OtpPinFieldDecoration.defaultPinBoxDecoration,
      mainAxisAlignment: MainAxisAlignment.center,
      otpPinFieldStyle: OtpPinFieldStyle(
        fieldBorderWidth: 1,
      ),
      maxLength: 6,
      showCursor: true,
      cursorColor: Colors.indigo,
    );
  }

  Widget _buildVerifyBtd() {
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
            navigateToPush(context, LandingScreen());
          },
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(vertical: deviceHeight * 0.01),
            child: Text(
              AppString.verify,
              style: TextStyle(
                fontFamily: 'urbanist_base',
                fontSize: 18,
                color: AppColor.colorWhite,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOtpContents() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.075),
      child: Text(
        AppString.otpContents,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          color: AppColor.colorGrey,
          fontFamily: 'urbanist_base',
        ),
      ),
    );
  }

  Widget _buildNotReceivedCode() {
    return Align(
      alignment: AlignmentDirectional.center,
      child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor: AppColor.colorWhite,
            foregroundColor: AppColor.colorWhite,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusDirectional.circular(deviceAverageSize * 0.025),
            ),
          ),
          onPressed: () {
            showModalBottomSheet(
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                isDismissible: false,
                context: context,
                constraints: BoxConstraints(maxHeight: deviceHeight * 0.5),
                builder: (context) {
                  return Column(mainAxisSize: MainAxisSize.min, children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: EdgeInsetsDirectional.all(deviceAverageSize * 0.005),
                        margin: EdgeInsetsDirectional.symmetric(vertical: deviceHeight * 0.015),
                        decoration: BoxDecoration(
                          color: AppColor.colorWhite,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close,
                          color: AppColor.colorBlack,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadiusDirectional.only(
                          topStart: Radius.circular(
                            deviceAverageSize * 0.045,
                          ),
                          topEnd: Radius.circular(
                            deviceAverageSize * 0.045,
                          ),
                        ),
                        color: AppColor.colorWhite,
                      ),
                      child: Column(
                        children: [
                          SizedBox(
                            height: deviceHeight * 0.05,
                          ),
                          Text(
                            AppString.notGetCode,
                            style: TextStyle(
                              fontFamily: 'urbanist_base',
                              fontSize: deviceAverageSize * 0.04,
                              color: AppColor.colorBlack,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(
                            height: deviceHeight * 0.03,
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.1),
                            child: Text(
                              textAlign: TextAlign.center,
                              AppString.notGetCodeContents,
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'urbanist_base',
                                color: AppColor.colorGrey,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: deviceHeight * 0.03,
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.04),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColor.colorWhite,
                                      side: BorderSide(
                                        color: AppColor.colorGrey,
                                        width: 1,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadiusDirectional.circular(deviceAverageSize * 0.025),
                                      ),
                                    ),
                                    onPressed: () {
                                      // navigateToPush(context, SignupScreen());
                                    },
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.symmetric(vertical: deviceHeight * 0.011),
                                      child: FittedBox(
                                        child: Text(
                                          AppString.sendAgain,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: 'urbanist_base',
                                            color: AppColor.colorGrey,
                                            fontWeight: FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: deviceWidth * 0.05,
                                ),
                                Expanded(
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColor.colorGreen,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadiusDirectional.circular(deviceAverageSize * 0.025),
                                      ),
                                    ),
                                    onPressed: () {
                                      // navigateToPush(context, SignupScreen());
                                    },
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.symmetric(vertical: deviceHeight * 0.01),
                                      child: FittedBox(
                                        child: Text(
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          AppString.changeNo,
                                          style: TextStyle(
                                            fontFamily: 'urbanist_base',
                                            fontSize: deviceAverageSize * 0.03,
                                            color: AppColor.colorWhite,
                                            fontWeight: FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            height: deviceHeight * 0.02,
                          )
                        ],
                      ),
                    )
                  ]);
                });
          },
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(vertical: deviceHeight * 0.011),
            child: Text(
              AppString.notReceivedCode,
              style: TextStyle(
                fontFamily: 'urbanist_base',
                fontSize: 18,
                color: AppColor.colorBlack,
                fontWeight: FontWeight.normal,
              ),
            ),
          )),
    );
  }
}
