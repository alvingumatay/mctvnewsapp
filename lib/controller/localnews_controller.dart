// ignore_for_file: avoid_print

import 'package:get/get.dart';
import 'package:mctvnewsapp/core/class/crud.dart';
import 'package:mctvnewsapp/core/class/statusrequest.dart';
import 'package:mctvnewsapp/core/functions/handlingdatacontroller.dart';
import 'package:mctvnewsapp/data/datasource/remote/localnews_data.dart';
import 'package:mctvnewsapp/data/model/localnewsmodel.dart';

abstract class LocalNewsController extends GetxController {
  getData();
}

class LocalNewsControllerImp extends LocalNewsController {
  // Ensures Crud is registered even if InitialBindings didn't load it
  late LocalNewsData localNewsData;
  List<LocalNewsModel> data = [];

  StatusRequest statusRequest = StatusRequest.none;

  @override
  getData() async {
    print("STEP 1: getData() started");
    statusRequest = StatusRequest.loading;
    update();

    try {
      var response =
          await localNewsData.getData().timeout(const Duration(seconds: 10));
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          data.clear();
          List responseData = response['data'];
          data.addAll(responseData.map((e) => LocalNewsModel.fromJson(e)));
        } else {
          statusRequest = StatusRequest.failure;
        }
      }
    } catch (e) {
      statusRequest = StatusRequest.serverfailure;
    }

    update();
  }

  @override
  void onInit() {
    if (!Get.isRegistered<Crud>()) {
      Get.put(Crud());
    }
    localNewsData = LocalNewsData(Get.find());
    getData();
    super.onInit();
  }
}
