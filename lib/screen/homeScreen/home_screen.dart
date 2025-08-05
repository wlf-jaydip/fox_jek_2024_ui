import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:fox_jex_2024_ui/constants/app_color.dart';
import 'package:fox_jex_2024_ui/constants/app_string.dart';
import 'package:fox_jex_2024_ui/screen/homeScreen/home_bloc.dart';

import '../../constants/app_device_size.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final _homeBloc = HomeBloc();
  TabController? tabBarController;

  @override
  void initState() {
    tabBarController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColor.colorWhite,
          leading: Container(),
          leadingWidth: 0,
          title: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset(
                'assets/images/location_image.png',
                width: deviceWidth * 0.08,
                fit: BoxFit.fill,
              ),
              SizedBox(
                width: deviceWidth * 0.02,
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppString.your_location,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: deviceAverageSize * 0.018,
                        color: AppColor.colorGrey,
                        fontFamily: 'urbanist_base',
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Flexible(
                          flex: 1,
                          child: Text(
                            AppString.location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: deviceAverageSize * 0.02,
                              fontWeight: FontWeight.w600,
                              color: AppColor.colorBlack,
                              fontFamily: 'urbanist_base',
                            ),
                          ),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down,
                          size: deviceAverageSize * 0.04,
                          color: AppColor.colorBlack,
                        )
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        backgroundColor: AppColor.colorWhite,
        body: _buildHomeScreen(),
      ),
    );
  }

  Widget _buildHomeScreen() {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSearchController(),
          _buildImageSlider(),
          _buildAnimatedContainer(),
          SizedBox(
            height: deviceHeight * 0.02,
          ),
          _buildTabBar(),
          _buildSpotLight(),
          SizedBox(
            height: deviceHeight * 0.1,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchController() {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: deviceWidth * 0.05,
        vertical: deviceHeight * 0.02,
      ),
      child: TextFormField(
        controller: _homeBloc.searchController,
        textAlignVertical: TextAlignVertical.center,
        keyboardType: TextInputType.phone,
        decoration: InputDecoration(
            contentPadding: EdgeInsetsDirectional.only(start: deviceWidth * 0.12, end: deviceWidth * 0.05),
            prefixIcon: Icon(
              Icons.search,
              size: deviceAverageSize * 0.03,
            ),
            hintText: AppString.findServices,
            hintStyle: TextStyle(
              color: AppColor.colorBlack.withValues(alpha: 0.5),
              fontFamily: 'urbanist_base',
              fontSize: deviceAverageSize * 0.023,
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

  Widget _buildImageSlider() {
    return CarouselSlider(
      options: CarouselOptions(
          autoPlay: true,
          viewportFraction: deviceWidth * 0.0024,
          onPageChanged: (index, reason) {
            _homeBloc.setIndexOfImage(index);
          }),
      items: _homeBloc.imageSlider.map((i) {
        return Builder(
          builder: (BuildContext context) {
            return FittedBox(
              child: Container(
                  width: deviceWidth,
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: deviceWidth * 0.03,
                    vertical: deviceHeight * 0.01,
                  ),
                  margin: EdgeInsetsDirectional.symmetric(
                    horizontal: deviceWidth * 0.02,
                  ),
                  decoration: BoxDecoration(
                      color: AppColor.colorGreen,
                      borderRadius: BorderRadiusDirectional.circular(
                        deviceAverageSize * 0.03,
                      ),
                      image: DecorationImage(
                          alignment: AlignmentDirectional.bottomEnd,
                          fit: BoxFit.scaleDown,
                          scale: 2.5,
                          image: AssetImage(
                            'assets/images/page_view_pizza_bg.png',
                          ))),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Align(
                        alignment: AlignmentDirectional.topEnd,
                        child: Text(
                          AppString.pizzaBudies,
                          style: TextStyle(
                            fontSize: deviceAverageSize * 0.015,
                            color: AppColor.colorWhite,
                            fontFamily: 'urbanist_base',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        AppString.offerTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          height: 0,
                          fontSize: deviceAverageSize * 0.04,
                          fontFamily: 'urbanist_base',
                          fontWeight: FontWeight.bold,
                          color: AppColor.colorWhite,
                        ),
                      ),
                      Text(
                        AppString.offerDiscounts,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'urbanist_base',
                          fontSize: deviceAverageSize * 0.04,
                          fontWeight: FontWeight.bold,
                          color: AppColor.colorWhite,
                        ),
                      ),
                      SizedBox(
                        width: deviceWidth * 0.5,
                        child: Text(
                          AppString.offerContents,
                          textAlign: TextAlign.start,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: deviceAverageSize * 0.02,
                            fontFamily: 'urbanist_base',
                            color: AppColor.colorWhite,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: deviceHeight * 0.01,
                      ),
                      Container(
                        decoration: BoxDecoration(
                            color: AppColor.colorWhite,
                            borderRadius: BorderRadiusDirectional.circular(
                              deviceAverageSize * 0.008,
                            )),
                        child: Padding(
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: deviceWidth * 0.022,
                            vertical: deviceHeight * 0.004,
                          ),
                          child: Text(
                            AppString.orderNow,
                            style: TextStyle(
                              color: AppColor.colorGreen,
                              fontFamily: 'urbanist_base',
                              fontWeight: FontWeight.bold,
                              fontSize: deviceAverageSize * 0.018,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: deviceHeight * 0.01,
                      ),
                      Text(
                        AppString.tcApply,
                        style: TextStyle(
                          fontFamily: 'urbanist_base',
                          fontSize: deviceAverageSize * 0.01,
                          color: AppColor.colorWhite,
                        ),
                      ),
                    ],
                  )),
            );
          },
        );
      }).toList(),
    );
  }

  Widget _buildAnimatedContainer() {
    return StreamBuilder(
        stream: _homeBloc.currentIndex.stream,
        builder: (context, asyncSnapshot) {
          return Padding(
            padding: EdgeInsetsDirectional.symmetric(vertical: deviceHeight * 0.01),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _homeBloc.imageSlider.length,
                (index) {
                  return AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    width: index == asyncSnapshot.data ? deviceWidth * 0.11 : deviceWidth * 0.025,
                    height: deviceWidth * 0.025,
                    margin: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.01),
                    decoration: BoxDecoration(
                      color: index == asyncSnapshot.data ? AppColor.colorGreen : AppColor.colorBlack.withValues(alpha: 0.2),
                      borderRadius: BorderRadiusDirectional.circular(deviceAverageSize * 0.02),
                    ),
                  );
                },
              ),
            ),
          );
        });
  }

  Widget _buildTabBar() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        SizedBox(
          height: deviceHeight * 0.05,
          child: StreamBuilder(
              stream: _homeBloc.tabBarIndex.stream,
              builder: (context, tabBarSnapshot) {
                return TabBar(
                  dividerColor: Colors.transparent,
                  dividerHeight: 0,
                  indicatorColor: Colors.transparent,
                  // indicator: BoxDecoration(
                  //     border: Border.all(color: AppColor.colorBlack),
                  //     color: AppColor.colorWhite,
                  //     borderRadius: BorderRadiusDirectional.circular(deviceAverageSize * 0.05)),
                  onTap: (index) {
                    _homeBloc.setIndexOfTabBar(index);
                  },
                  tabs: [
                    Tab(
                      child: Container(
                        padding: EdgeInsetsDirectional.symmetric(
                          horizontal: deviceWidth * 0.05,
                          vertical: deviceHeight * 0.01,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: tabBarSnapshot.data == 0 ? AppColor.colorGreen : AppColor.colorBlack,
                          ),
                          color: tabBarSnapshot.data == 0 ? AppColor.colorGreen : AppColor.colorWhite,
                          borderRadius: BorderRadiusDirectional.circular(
                            deviceAverageSize * 0.05,
                          ),
                        ),
                        child: FittedBox(
                          child: Text(
                            AppString.transport,
                            style: TextStyle(
                                fontFamily: "urbanist_base",
                                fontSize: deviceAverageSize * 0.022,
                                color: tabBarSnapshot.data == 0 ? AppColor.colorWhite : AppColor.colorBlack,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                    Tab(
                      child: Container(
                        padding: EdgeInsetsDirectional.symmetric(
                          horizontal: deviceWidth * 0.06,
                          vertical: deviceHeight * 0.01,
                        ),
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: tabBarSnapshot.data == 1 ? AppColor.colorGreen : AppColor.colorBlack,
                            ),
                            color: tabBarSnapshot.data == 1 ? AppColor.colorGreen : AppColor.colorWhite,
                            borderRadius: BorderRadiusDirectional.circular(deviceAverageSize * 0.05)),
                        child: FittedBox(
                          child: Text(
                            AppString.delivery,
                            style: TextStyle(
                                fontFamily: "urbanist_base",
                                fontSize: deviceAverageSize * 0.022,
                                color: tabBarSnapshot.data == 1 ? AppColor.colorWhite : AppColor.colorBlack,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                    Tab(
                      child: Container(
                        padding: EdgeInsetsDirectional.symmetric(
                          horizontal: deviceWidth * 0.06,
                          vertical: deviceHeight * 0.01,
                        ),
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: tabBarSnapshot.data == 2 ? AppColor.colorGreen : AppColor.colorBlack,
                            ),
                            color: tabBarSnapshot.data == 2 ? AppColor.colorGreen : AppColor.colorWhite,
                            borderRadius: BorderRadiusDirectional.circular(deviceAverageSize * 0.05)),
                        child: FittedBox(
                          child: Text(
                            AppString.provider,
                            style: TextStyle(
                                fontFamily: "urbanist_base",
                                fontSize: deviceAverageSize * 0.022,
                                color: tabBarSnapshot.data == 2 ? AppColor.colorWhite : AppColor.colorBlack,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }),
        ),
        _buildTabBarView(),
      ],
    );
  }

  Widget _buildTabBarView() {
    return Container(
      constraints: BoxConstraints(
        maxHeight: deviceHeight * 0.3,
      ),
      // height: deviceHeight * 0.23,
      child: TabBarView(controller: tabBarController, physics: NeverScrollableScrollPhysics(), children: [
        _buildGridView(_homeBloc.transformList),
        _buildGridView(_homeBloc.deliveryList),
        _buildGridView(_homeBloc.providerList),
      ]),
    );
  }

  Widget _buildGridView(List<Map<String, dynamic>> data) {
    return GridView.builder(
      scrollDirection: Axis.vertical,
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: deviceWidth * 0.03,
        vertical: deviceHeight * 0.02,
      ),
      itemCount: data.length >= 8 ? 8 : data.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 1.3,
        // mainAxisExtent: deviceWidth * 0.23,
        // mainAxisSpacing: deviceHeight * 0.03,
      ),
      itemBuilder: (context, index) {
        print('${index} ${data.length}');
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            (data.length > 8 && index == 7)
                ? CircleAvatar(
                    radius: deviceAverageSize * 0.04,
                    backgroundColor: AppColor.colorGrey.withValues(
                      alpha: 0.2,
                    ),
                    child: Image.asset(
                      'assets/images/more_btd.png',
                      fit: BoxFit.contain,
                      width: deviceWidth * 0.051,
                      height: deviceHeight * 0.06,
                    ),
                  )
                : Image.asset(
                    data[index]['image'],
                    fit: BoxFit.fill,
                    width: deviceWidth * 0.13,
                    height: deviceHeight * 0.06,
                  ),
            SizedBox(
              height: deviceHeight * 0.005,
            ),
            data.length >= 8
                ? Text(
                    '${data[index]['title']}',
                    maxLines: 1,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'urbanist_base',
                      fontSize: deviceAverageSize * 0.025,
                      color: AppColor.colorBlack,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : Text(
                    '${AppString.view_more}',
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'urbanist_base',
                      fontSize: deviceAverageSize * 0.025,
                      color: AppColor.colorBlack,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ],
        );
      },
    );
  }

  Widget _buildSpotLight() {
    return Container(
        constraints: BoxConstraints(
          maxHeight: deviceHeight * 0.4,
          maxWidth: deviceWidth,
          minWidth: deviceWidth,
        ),
        padding: EdgeInsetsDirectional.symmetric(
          vertical: deviceHeight * 0.03,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentDirectional.topCenter,
            end: AlignmentDirectional.bottomCenter,
            colors: [
              AppColor.colorGreen,
              AppColor.colorGreen.withValues(alpha: 0.2),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: deviceWidth * 0.05,
              ),
              child: Text(
                '${AppString.inSpotLight}',
                style: TextStyle(
                  fontFamily: 'urbanist_base',
                  fontSize: deviceAverageSize * 0.034,
                  fontWeight: FontWeight.bold,
                  color: AppColor.colorWhite,
                ),
              ),
            ),
            SizedBox(
              height: deviceHeight * 0.02,
            ),
            Expanded(
              child: ListView.builder(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.05),
                  shrinkWrap: true,
                  itemCount: _homeBloc.inSpotLightList.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return FittedBox(
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColor.colorWhite,
                          borderRadius: BorderRadiusDirectional.circular(
                            deviceAverageSize * 0.033,
                          ),
                        ),
                        margin: EdgeInsetsDirectional.symmetric(
                          horizontal: deviceWidth * 0.02,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Image.asset(
                              _homeBloc.inSpotLightList[index]['image'],
                              height: deviceWidth * 0.28,
                              width: deviceWidth * 0.4,
                              fit: BoxFit.fill,
                            ),
                            SizedBox(
                              height: deviceHeight * 0.01,
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.02),
                              child: Text(
                                _homeBloc.inSpotLightList[index]['title'],
                                style: TextStyle(
                                  fontFamily: 'urbanist_base',
                                  fontSize: deviceAverageSize * 0.025,
                                  fontWeight: FontWeight.bold,
                                  color: AppColor.colorBlack,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: deviceWidth * 0.01,
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.02),
                              child: Text(
                                _homeBloc.inSpotLightList[index]['subtitle'],
                                style: TextStyle(
                                  fontFamily: 'urbanist_base',
                                  fontSize: deviceAverageSize * 0.02,
                                  fontWeight: FontWeight.bold,
                                  color: AppColor.colorGrey,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: deviceWidth * 0.01,
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.02),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.watch_later_outlined,
                                    size: deviceAverageSize * 0.025,
                                    color: AppColor.colorBlack,
                                  ),
                                  SizedBox(
                                    width: deviceWidth * 0.015,
                                  ),
                                  Text(
                                    _homeBloc.inSpotLightList[index]['time'],
                                    style: TextStyle(
                                      fontFamily: 'urbanist_base',
                                      fontSize: deviceAverageSize * 0.025,
                                      color: AppColor.colorBlack,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: deviceHeight * 0.01,
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(horizontal: deviceWidth * 0.02),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    color: AppColor.colorOrange,
                                    size: deviceAverageSize * 0.025,
                                  ),
                                  SizedBox(
                                    width: deviceWidth * 0.02,
                                  ),
                                  Text(
                                    _homeBloc.inSpotLightList[index]['rating'],
                                    style: TextStyle(
                                      fontFamily: 'urbanist_base',
                                      fontSize: deviceAverageSize * 0.02,
                                      color: AppColor.colorBlack,
                                    ),
                                  ),
                                  SizedBox(
                                    width: deviceWidth * 0.02,
                                  ),
                                  Text(
                                    '(${_homeBloc.inSpotLightList[index]['tot_rating']})',
                                    style: TextStyle(
                                      fontFamily: 'urbanist_base',
                                      fontSize: deviceAverageSize * 0.02,
                                      color: AppColor.colorBlack,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: deviceHeight * 0.015,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
            ),
          ],
        ));
  }
}
