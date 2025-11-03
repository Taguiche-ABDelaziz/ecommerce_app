import 'package:ecommerce/view/screnn/home.dart';
import 'package:ecommerce/view/screnn/settings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class HomeScrennController extends GetxController {
  changPage(int i);
}

class HomeScrennControllerImp extends HomeScrennController {
  int currentpage = 0;

  List<Widget> listPage = [
    const HomePage(),
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [Center(child: Text("Settings"))],
    ),
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [Center(child: Text("Profile"))],
    ),
    const Settings(),
  ];
  List bottomappbar = [
    {"title": "54".tr, "icon": Icons.home},
    {"title": "57".tr, "icon": Icons.notifications_active_outlined},
    {"title": "56".tr, "icon": Icons.person_pin_outlined},
    {"title": "55".tr, "icon": Icons.settings},
  ];

  @override
  changPage(int i) {
    currentpage = i;
    update();
  }
}
