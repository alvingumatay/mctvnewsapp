import 'package:mctvnewsapp/core/class/crud.dart';
import 'package:mctvnewsapp/linkapi.dart';

class AdsData {
  Crud crud;

  AdsData(this.crud);

  getData() async {
    var response = await crud.postData(AppLink.ads, {});
    return response.fold((l) => l, (r) => r);
  }
}
