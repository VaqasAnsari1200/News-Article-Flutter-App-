
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:news_article/resources/utility/app_url.dart';
import '../../../model/category/categories_model.dart';

class CategoriesRepository {


  Future<CategoriesModel> getNewsCategory(String category,int page , int limit)async {

    try{
      final query = category.isEmpty ? "general" : category.toLowerCase();
      final uri = Uri.parse('${AppUrl.baseUrl}?category=$query&country=us&page=$page&pageSize=$limit&apiKey=${AppUrl.apiKey}');
      final response = await http.get(uri);
      if (kDebugMode) {
        print("Page: $page");
        print(response.body);
      }
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return CategoriesModel.fromJson(data);
      }else{
        throw HttpException(
            'Failed to fetch news. Status code: ${response.statusCode}');
      }
    }on SocketException {
      throw Exception("No Internet connection. Please check your network.");
    }on FormatException {
      throw Exception("Invalid response format from server.");
    }on HttpException catch (e) {
      throw Exception("HTTP error: ${e.message}");
    }
    catch(e){
      throw Exception("Unexpected error: $e");
    }
  }


  Future<CategoriesModel> getTopHeadlineNews()async{
    try{
      final uri = Uri.parse('${AppUrl.baseUrl}?category=general&country=us&apiKey=${AppUrl.apiKey}');
      final response = await http.get(uri);
      if(kDebugMode){
        print(response.body);
      }
      if(response.statusCode==200){
        final data = jsonDecode(response.body);
        return CategoriesModel.fromJson(data);
      }else{
        throw Exception("Failed to fetch news. Status code: ${response.statusCode}");
      }
    }on SocketException {
      throw Exception("No Internet connection. Please check your network.");
    }
    catch(e){
      throw Exception("Unexpected error: $e");
    }

  }
}