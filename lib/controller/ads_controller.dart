// ignore_for_file: avoid_print

import 'package:get/get.dart';
import 'package:mctvnewsapp/core/class/crud.dart';
import 'package:mctvnewsapp/core/class/statusrequest.dart';
import 'package:mctvnewsapp/core/functions/handlingdatacontroller.dart';
import 'package:mctvnewsapp/data/datasource/remote/ads_data.dart';
import 'package:mctvnewsapp/data/model/adsmodel.dart';

abstract class AdsController extends GetxController {
  getData();
}

class AdsControllerImp extends AdsController {
  // Ensures Crud is registered even if InitialBindings didn't load it
  late AdsData adsData;
  List<AdsModel> data = [];

  StatusRequest statusRequest = StatusRequest.none;

  @override
  getData() async {
    statusRequest = StatusRequest.loading;
    update();

    try {
      var response =
          await adsData.getData().timeout(const Duration(seconds: 10));
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          data.clear();
          List responseData = response['data'];
          data.addAll(responseData.map((e) => AdsModel.fromJson(e)));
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
    adsData = AdsData(Get.find());
    getData();
    super.onInit();
  }
}
