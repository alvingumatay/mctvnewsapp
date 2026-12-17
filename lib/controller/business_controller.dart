// ignore_for_file: avoid_print

import 'package:get/get.dart';
import 'package:mctvnewsapp/core/class/crud.dart';
import 'package:mctvnewsapp/core/class/statusrequest.dart';
import 'package:mctvnewsapp/core/functions/handlingdatacontroller.dart';
import 'package:mctvnewsapp/data/datasource/remote/business_data.dart';
import 'package:mctvnewsapp/data/model/businessmodel.dart';

abstract class BusinessController extends GetxController {
  getData();
}

class BusinessControllerImp extends BusinessController {
  // Ensures Crud is registered even if InitialBindings didn't load it
  late BusinessData businessData;
  List<BusinessModel> data = [];

  StatusRequest statusRequest = StatusRequest.none;

  @override
  getData() async {
    print("STEP 1: getData() started");
    statusRequest = StatusRequest.loading;
    update();

    try {
      var response =
          await businessData.getData().timeout(const Duration(seconds: 10));
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          data.clear();
          List responseData = response['data'];
          data.addAll(responseData.map((e) => BusinessModel.fromJson(e)));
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
    businessData = BusinessData(Get.find());
    getData();
    super.onInit();
  }
}
