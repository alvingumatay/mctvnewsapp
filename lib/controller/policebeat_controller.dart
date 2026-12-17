// ignore_for_file: avoid_print

import 'package:get/get.dart';
import 'package:mctvnewsapp/core/class/crud.dart';
import 'package:mctvnewsapp/core/class/statusrequest.dart';
import 'package:mctvnewsapp/core/functions/handlingdatacontroller.dart';
import 'package:mctvnewsapp/data/datasource/remote/policebeat_data.dart';
import 'package:mctvnewsapp/data/model/policebeatmodel.dart';

abstract class PoliceBeatController extends GetxController {
  getData();
}

class PoliceBeatControllerImp extends PoliceBeatController {
  // Ensures Crud is registered even if InitialBindings didn't load it
  late PoliceBeatData policeBeatData;
  List<PoliceBeatModel> data = [];

  StatusRequest statusRequest = StatusRequest.none;

  @override
  getData() async {
    print("STEP 1: getData() started");
    statusRequest = StatusRequest.loading;
    update();

    try {
      var response =
          await policeBeatData.getData().timeout(const Duration(seconds: 10));
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          data.clear();
          List responseData = response['data'];
          data.addAll(responseData.map((e) => PoliceBeatModel.fromJson(e)));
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
    policeBeatData = PoliceBeatData(Get.find());
    getData();
    super.onInit();
  }
}
