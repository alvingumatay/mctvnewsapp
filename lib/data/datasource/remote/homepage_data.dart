import 'package:mctvnewsapp/core/class/crud.dart';
import 'package:mctvnewsapp/linkapi.dart';

class HomePageData {
  Crud crud;

  HomePageData(this.crud);

  getData() async {
    var response = await crud.postData(AppLink.homepage, {});
    return response.fold((l) => l, (r) => r);
  }
}
