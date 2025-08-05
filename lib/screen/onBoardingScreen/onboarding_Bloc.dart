import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';

import '../../constants/app_string.dart';

class OnBoardingBloc {
  /// Declare Variable
  final currentIndex = BehaviorSubject<int?>.seeded(0);
  final pageController = PageController();
  List<Map<String, dynamic>> onBoardingImageList = [
    {
      'image': 'assets/images/on_boarding_image_1.png',
      'title': AppString.onBoardingTitleFirst,
      'contents': AppString.onBoardingContentsFirst,
    },
    {
      'image': 'assets/images/on_boarding_image_2.png',
      'title': AppString.onBoardingTitleSecond,
      'contents': AppString.onBoardingContentsSecond,
    },
    {
      'image': 'assets/images/on_boarding_image_3.png',
      'title': AppString.onBoardingTitleThird,
      'contents': AppString.onBoardingContentsThird,
    },
  ];

  setIndexOfImage(int? index) {
    currentIndex.sink.add(index);
  }
}
