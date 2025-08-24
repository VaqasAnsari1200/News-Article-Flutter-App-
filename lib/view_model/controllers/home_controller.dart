import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../model/category/categories_model.dart';
import '../../resources/repository/category/categories_repository.dart';

class HomeController extends GetxController {
  final _api = CategoriesRepository();
  var topHeadlines = <Articles>[].obs;
  RxBool isLoading = false.obs;
  var searchController = TextEditingController();



  Future<void> getTopHeadlines()async{

    isLoading.value =true ;
    try{
      final response = await _api.getTopHeadlineNews();
      topHeadlines.value=response.articles!;

    }catch(e){
      Get.snackbar('error', e.toString());
      isLoading.value=false;
    }finally{
      isLoading.value=false;
    }
  }


}