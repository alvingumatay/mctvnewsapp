import 'package:mctvnewsapp/core/class/crud.dart';
import 'package:mctvnewsapp/linkapi.dart';

class BusinessData {
  Crud crud;

  BusinessData(this.crud);

  getData() async {
    var response = await crud.postData(AppLink.business, {});
    return response.fold((l) => l, (r) => r);
  }
}
