// ignore_for_file: prefer_const_constructors, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mctvnewsapp/core/class/crud.dart';
import 'package:mctvnewsapp/core/services/services.dart';
// import 'package:mctvnewsapp/view/screen/homepage.dart';
import 'package:mctvnewsapp/view/screen/homescreen.dart';
// import 'package:mctvnewsapp/view/screen/homescreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final myServices = await MyServices().init();
  Get.put(myServices, permanent: true);
  Get.put(Crud(), permanent: true);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
