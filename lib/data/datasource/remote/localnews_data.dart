import 'package:mctvnewsapp/core/class/crud.dart';
import 'package:mctvnewsapp/linkapi.dart';

class LocalNewsData {
  Crud crud;

  LocalNewsData(this.crud);

  getData() async {
    var response = await crud.postData(AppLink.localnews, {});
    return response.fold((l) => l, (r) => r);
  }
}
