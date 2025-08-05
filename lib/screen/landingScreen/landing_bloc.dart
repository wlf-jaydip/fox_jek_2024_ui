import 'package:flutter/material.dart';
import 'package:fox_jex_2024_ui/screen/accountScreen/account_screen.dart';
import 'package:fox_jex_2024_ui/screen/homeScreen/home_screen.dart';
import 'package:fox_jex_2024_ui/screen/orderScreen/order_screen.dart';
import 'package:rxdart/rxdart.dart';

class LandingBloc {
  final currentIndex = BehaviorSubject<int>.seeded(0);
  List<Widget> currentScreen = [
    HomeScreen(),
    OrderScreen(),
    AccountScreen(),
  ];

  changeBottomNaviIndex(int index) {
    currentIndex.sink.add(index);
  }
}
