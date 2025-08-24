
import 'package:news_article/resources/routes/routes_name.dart';
import 'package:news_article/view/screens/article_screen.dart';
import 'package:news_article/view/screens/category_screen.dart';

import '../../view/screens/home_screen.dart';
import '../../view/screens/splash_screen.dart';
import 'package:get/get.dart';
class AppRoutes {

  static appRoutes ()=>[
    GetPage(
      name: RoutesName.splashScreen,
      page: ()=>SplashScreen(),
      transitionDuration: Duration(milliseconds: 200),
      transition: Transition.leftToRightWithFade,
    ),
    GetPage(
      name: RoutesName.homeScreen,
      page: ()=>HomeScreen(),
      transitionDuration: Duration(milliseconds: 200),
      transition: Transition.leftToRightWithFade,
    ),
    GetPage(
      name: RoutesName.categoriesScreen,
      page: ()=>CategoriesScreen(categoryName: Get.arguments),
      transitionDuration: Duration(milliseconds: 200),
      transition: Transition.leftToRightWithFade,
    ),
    GetPage(
      name: RoutesName.articleScreen,
      page: ()=>ArticleScreen(),
      transitionDuration: Duration(milliseconds: 200),
      transition: Transition.leftToRightWithFade,
    ),
  ];
}