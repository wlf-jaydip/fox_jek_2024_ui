import 'package:flutter/material.dart';
import 'package:fox_jex_2024_ui/constants/app_color.dart';
import 'package:fox_jex_2024_ui/constants/app_device_size.dart';
import 'package:fox_jex_2024_ui/constants/app_string.dart';
import 'package:fox_jex_2024_ui/constants/my_flutter_app_icons.dart';
import 'package:fox_jex_2024_ui/screen/landingScreen/landing_bloc.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  final _landingBloc = LandingBloc();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.colorWhite,
      body: StreamBuilder(
          stream: _landingBloc.currentIndex.stream,
          builder: (context, asyncSnapshot) {
            return _landingBloc.currentScreen[asyncSnapshot.data ?? 0];
          }),
      bottomNavigationBar: _buildBottomNavi(),
    );
  }

  Widget _buildBottomNavi() {
    return StreamBuilder(
        stream: _landingBloc.currentIndex.stream,
        builder: (context, indexSnapshot) {
          return BottomNavigationBar(
            backgroundColor: AppColor.colorWhite,
            currentIndex: indexSnapshot.data ?? 0,
            onTap: (value) {
              _landingBloc.changeBottomNaviIndex(value);
            },
            selectedItemColor: AppColor.colorGreen,
            selectedFontSize: deviceAverageSize * 0.023,
            unselectedFontSize: deviceAverageSize * 0.023,
            iconSize: deviceAverageSize * 0.04,
            type: BottomNavigationBarType.fixed,
            unselectedItemColor: AppColor.colorBlack,
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: '${AppString.bottom_home}',
              ),
              BottomNavigationBarItem(
                icon: Icon(MyFlutterApp.order_icon),
                label: '${AppString.bottom_order}',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline_rounded),
                label: '${AppString.bottom_account}',
              ),
            ],
          );
        });
  }
}
