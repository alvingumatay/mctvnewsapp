// ignore_for_file: avoid_print

import 'package:get/get.dart';
import 'package:mctvnewsapp/core/class/crud.dart';
import 'package:mctvnewsapp/core/class/statusrequest.dart';
import 'package:mctvnewsapp/core/functions/handlingdatacontroller.dart';
import 'package:mctvnewsapp/data/datasource/remote/homepage_data.dart';
import 'package:mctvnewsapp/data/model/homepagemodel.dart';

abstract class HomePageController extends GetxController {
  getData();
}

class HomePageControllerImp extends HomePageController {
  // Ensures Crud is registered even if InitialBindings didn't load it
  late HomePageData homePageData;
  List<HomePageModel> data = [];

  StatusRequest statusRequest = StatusRequest.none;

  @override
  getData() async {
    statusRequest = StatusRequest.loading;
    update();

    var response =
        await homePageData.getData().timeout(const Duration(seconds: 10));
    statusRequest = handlingData(response);

    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        data.clear();

        List listB = response['content_b']?['data'] ?? [];
        List listF = response['content_f']?['data'] ?? [];
        List listI = response['content_i']?['data'] ?? [];
        List listG = response['content_s']?['data'] ?? [];

        data.addAll(listB.map((e) => HomePageModel.fromJson(e)));
        data.addAll(listF.map((e) => HomePageModel.fromJson(e)));
        data.addAll(listI.map((e) => HomePageModel.fromJson(e)));
        data.addAll(listG.map((e) => HomePageModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }

    update();
  }

  @override
  void onInit() {
    if (!Get.isRegistered<Crud>()) {
      Get.put(Crud());
    }
    homePageData = HomePageData(Get.find());
    getData();
    super.onInit();
  }
}
