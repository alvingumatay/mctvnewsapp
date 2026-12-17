// ignore_for_file: prefer_const_literals_to_create_immutables, avoid_renaming_method_parameters

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mctvnewsapp/view/screen/homepage.dart';

abstract class HomeScreenController extends GetxController {
  changePage(int currentpage);
}

class HomeScreenControllerImp extends HomeScreenController {
  int currentpage = 0;
  List<Widget> listPage = [
    HomePage(),
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [const Center(child: Text("hEADLINES"))],
    ),
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [const Center(child: Text("Notification"))],
    ),
  ];

  List bottomappbar = [
    {"icon": Icons.home},
    {"icon": Icons.offline_bolt_rounded},
    {"icon": Icons.notifications_outlined},
  ];

  @override
  changePage(int i) {
    currentpage = i;
    update();
  }
}
