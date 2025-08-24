
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_article/resources/components/build_text_field.dart';
import 'package:news_article/resources/routes/routes_name.dart';
import 'package:news_article/view/screens/article_screen.dart';
import 'package:news_article/view_model/controllers/home_controller.dart';
import '../../resources/components/category_card.dart';
import 'package:intl/intl.dart';
import 'category_screen.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController controller = Get.put(HomeController());
  @override
  void initState() {
    super.initState();
    controller.getTopHeadlines();
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('News App'),
      ),

      body: ListView(
          children: [

            //BuildTextField(hintText: 'Search With Categories',suffixIcon: Icon(Icons.search),controller: controller.searchController,),
            SizedBox(height: 10,),

            Text(textAlign: TextAlign.center,'TOP HEADLINE',style: GoogleFonts.poppins(fontSize: 15,fontWeight: FontWeight.bold),),
            topHeadlines(),

            Text(textAlign: TextAlign.center,'CATEGORIES',style: GoogleFonts.poppins(fontSize: 15,fontWeight: FontWeight.bold),),
            typesOfCategory(),
          ]
      ),
    );
  }






  //for to HeadLine news Function created here
  topHeadlines() {
    final format = DateFormat('MMMM dd, yyyy');
    final height = MediaQuery.sizeOf(context).height*1;
    final width = MediaQuery.sizeOf(context).width*1;
    return Obx((){
      if(controller.isLoading.value){
        return Center(child: SpinKitCircle(color: Colors.blue, size: 50.0));
      }else if(controller.topHeadlines.isEmpty){
        return Center(child: Text("No articles found"));
      }else{
        return SizedBox(height: height*0.5,
          child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: controller.topHeadlines.length,
            itemBuilder: (context, index) {
              var data = controller.topHeadlines[index];
              DateTime dateTime = DateTime.parse(data.publishedAt.toString());
              return SizedBox(
                child: InkWell(
                  onTap: (){Get.to(()=>ArticleScreen(),arguments: data);},
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(height: height*0.6,width: width*0.9,
                        child:Padding(
                          padding:  EdgeInsets.symmetric(
                            horizontal: height*0.02,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child:
                            data.urlToImage != null && data.urlToImage!.isNotEmpty?
                            CachedNetworkImage(
                              imageUrl: data.urlToImage.toString(),
                              fit: BoxFit.cover,
                              placeholder: (context, url) => spinkit2,
                              errorWidget: (context, url, error) => Icon(Icons.error,color: Colors.red,),
                            ):Icon(Icons.broken_image, size: 50, color: Colors.grey),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        child: Card(
                          elevation: 5,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Container(
                              alignment: Alignment.bottomCenter,
                              height: height*0.18,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(width: width*0.7,
                                    child: Text(data.title.toString(),
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.poppins(fontSize: 17,fontWeight: FontWeight.w700),) ,
                                  ),
                                  Spacer(),
                                  Container(width: width*0.7,
                                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(data.source!.name.toString(),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.poppins(fontSize: 13,fontWeight: FontWeight.w600,color: Colors.blue),),
                                        ),
                                        Text(format.format(dateTime),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.poppins(fontSize: 12,fontWeight: FontWeight.w500),)
                                      ],
                                    ),)
                                ],),),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },),
        );
      }
    });
  }

  typesOfCategory() {
    return Column(
      children: [
        CategoryCard(categoryName:'Technology',callback: (){Get.to(() => CategoriesScreen(categoryName: "technology"));}),
        CategoryCard(categoryName:'Sports',callback: (){Get.to(() => CategoriesScreen(categoryName: "sports"));}),
        CategoryCard(categoryName:'Entertainment',callback: (){Get.to(() => CategoriesScreen(categoryName: "entertainment"));}),
        CategoryCard(categoryName:'Health',callback: (){Get.to(() => CategoriesScreen(categoryName: "health"));}),
        CategoryCard(categoryName:'Business',callback: (){Get.to(() => CategoriesScreen(categoryName: "business"));}),
        CategoryCard(categoryName:'Education',callback: (){Get.to(() => CategoriesScreen(categoryName: "education"));}),
        CategoryCard(categoryName:'Food',callback: (){Get.to(() => CategoriesScreen(categoryName: "food"));}),
        CategoryCard(categoryName:'Fashion',callback: (){Get.to(() => CategoriesScreen(categoryName: "fashion"));})
      ],
    );
  }
}
