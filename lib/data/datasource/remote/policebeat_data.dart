import 'package:mctvnewsapp/core/class/crud.dart';
import 'package:mctvnewsapp/linkapi.dart';

class PoliceBeatData {
  Crud crud;

  PoliceBeatData(this.crud);

  getData() async {
    var response = await crud.postData(AppLink.policebeat, {});
    return response.fold((l) => l, (r) => r);
  }
}
