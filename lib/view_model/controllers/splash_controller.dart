import 'dart:async';

import 'package:get/get.dart';

import '../../resources/routes/routes_name.dart';
import '../../view/screens/home_screen.dart';
class SplashController extends GetxController{

  void timer(){
    Timer(Duration(seconds: 5),(){
     Get.offNamed(RoutesName.homeScreen);
      Get.off(()=>HomeScreen());
    });
  }
}