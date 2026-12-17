import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:mctvnewsapp/core/constant/routes.dart';
// import 'package:mctvnewsapp/data/model/localnewsmodel.dart';
import 'package:mctvnewsapp/view/screen/homescreen.dart';
// import 'package:mctvnewsapp/view/screen/localnews.dart';

List<GetPage<dynamic>>? routes = [
  // GetPage(name: "/", page: () => ServiceDetails()),
  // GetPage(name: "/", page: () => ServiceFee()),
  //Auth//

////
  GetPage(name: AppRoute.homepage, page: () => HomeScreen()),
  // GetPage(name: AppRoute.localnews, page: () => LocalNews(localNewsModel: LocalNewsModel.,)),
];
