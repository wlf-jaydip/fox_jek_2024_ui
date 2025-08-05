import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

import '../../constants/app_string.dart';

class HomeBloc {
  final searchController = TextEditingController();

  List<int> imageSlider = [1, 2, 2];

  final currentIndex = BehaviorSubject<int?>.seeded(0);
  final tabBarIndex = BehaviorSubject<int?>.seeded(0);
  List<Map<String, dynamic>> transformList = [
    {
      'image': 'assets/images/car.png',
      'title': AppString.car_rent,
    },
    {
      'image': 'assets/images/bike.png',
      'title': AppString.bike_rent,
    },
    {
      'image': 'assets/images/box.png',
      'title': AppString.courier,
    },
    {
      'image': 'assets/images/gift.png',
      'title': AppString.coupon,
    },
    {
      'image': 'assets/images/white_car.png',
      'title': AppString.taxi_ride,
    },
    {
      'image': 'assets/images/scooter.png',
      'title': AppString.bike_ride,
    },
  ];
  List<Map<String, dynamic>> deliveryList = [
    {
      'image': 'assets/images/burger.png',
      'title': AppString.taxi_ride,
    },
    {
      'image': 'assets/images/medici.png',
      'title': AppString.courier,
    },
    {
      'image': 'assets/images/soda.png',
      'title': AppString.bike_ride,
    },
    {
      'image': 'assets/images/rose.png',
      'title': AppString.car_rent,
    },
    {
      'image': 'assets/images/petrol.png',
      'title': AppString.bike_ride,
    },
    {
      'image': 'assets/images/grossary.png',
      'title': AppString.coupon,
    },
    {
      'image': 'assets/images/books.png',
      'title': AppString.courier,
    },
    {
      'image': 'assets/images/water.png',
      'title': AppString.courier,
    },
  ];
  List<Map<String, dynamic>> providerList = [
    {
      'image': 'assets/images/rose.png',
      'title': AppString.car_rent,
    },
    {
      'image': 'assets/images/petrol.png',
      'title': AppString.bike_ride,
    },
    {
      'image': 'assets/images/car.png',
      'title': AppString.car_rent,
    },
    {
      'image': 'assets/images/scooter.png',
      'title': AppString.bike_ride,
    },
    {
      'image': 'assets/images/rose.png',
      'title': AppString.car_rent,
    },
    {
      'image': 'assets/images/petrol.png',
      'title': AppString.bike_ride,
    },
    {
      'image': 'assets/images/car.png',
      'title': AppString.car_rent,
    },
    {
      'image': 'assets/images/scooter.png',
      'title': AppString.bike_ride,
    },
    {
      'image': 'assets/images/car.png',
      'title': AppString.car_rent,
    },
    {
      'image': 'assets/images/scooter.png',
      'title': AppString.bike_ride,
    },
  ];

  List<Map<String, dynamic>> inSpotLightList = [
    {
      'image': 'assets/images/sweets.png',
      'title': AppString.foodies,
      'subtitle': AppString.foodDelivery,
      'time': AppString.foodTime,
      'rating': AppString.foodRatting,
      'tot_rating': AppString.foodRattingTotal,
    },
    {
      'image': 'assets/images/person.png',
      'title': AppString.personTitle,
      'subtitle': AppString.personSub,
      'time': AppString.personTime,
      'rating': AppString.personRatting,
      'tot_rating': AppString.personRattingTotal,
    },
    {
      'image': 'assets/images/sweets.png',
      'title': AppString.foodies,
      'subtitle': AppString.foodDelivery,
      'time': AppString.foodTime,
      'rating': AppString.foodRatting,
      'tot_rating': AppString.foodRattingTotal,
    },
    {
      'image': 'assets/images/person.png',
      'title': AppString.personTitle,
      'subtitle': AppString.personSub,
      'time': AppString.personTime,
      'rating': AppString.personRatting,
      'tot_rating': AppString.personRattingTotal,
    },
  ];
  setIndexOfImage(int? index) {
    currentIndex.sink.add(index);
  }

  setIndexOfTabBar(int? index) {
    tabBarIndex.sink.add(index);
  }
}
