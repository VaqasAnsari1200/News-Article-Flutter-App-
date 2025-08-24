import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:news_article/model/category/categories_model.dart';
import 'package:news_article/resources/repository/category/categories_repository.dart';

class CategoriesController extends GetxController {

  final _api = CategoriesRepository();
  ScrollController scrollController = ScrollController();
  var articles = <Articles>[].obs;

  RxBool isLoading = false.obs;
  int page = 1;
  final int limit = 10 ;
  RxBool hasMore = true.obs;

  @override
  void onInit() {
    super.onInit();
     // Initial fetch
    scrollController.addListener(() {
      if (scrollController.position.pixels >= scrollController.position.maxScrollExtent &&
          !isLoading.value &&
          hasMore.value) {
        getNewsCategory( );
      }
    });
  }

  Future<void> getNewsCategory({String category = ''})async{
    if(isLoading.value || !hasMore.value) return;
    isLoading.value =true ;
    try{
      final response = await _api.getNewsCategory(category,page,limit);
    if(response.articles!.isEmpty){
      hasMore.value = false;
    }else{
      articles.addAll(response.articles!);
      page++;

    }

    }catch(e){
      Get.snackbar('error', e.toString());
      isLoading.value=false;
    }finally{
      isLoading.value=false;
    }
  }

}