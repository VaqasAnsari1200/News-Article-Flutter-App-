
  import 'package:flutter/material.dart';
  import 'package:news_article/view/screens/article_screen.dart';
  import 'package:news_article/view_model/controllers/categories_controller.dart';
  import 'package:get/get.dart';
  import 'package:google_fonts/google_fonts.dart';
  import 'package:flutter_spinkit/flutter_spinkit.dart';
  import 'package:cached_network_image/cached_network_image.dart';
  import 'package:intl/intl.dart';
  class CategoriesScreen extends StatefulWidget {
    final String categoryName ;
    const CategoriesScreen({super.key,required this.categoryName});

    @override
    State<CategoriesScreen> createState() => _CategoriesScreenState();
  }

  class _CategoriesScreenState extends State<CategoriesScreen> {
    final CategoriesController categoriesController = Get.put(CategoriesController());

    //refresh the articles
    Future refresh ()async{
      categoriesController.articles.clear();
      await categoriesController.getNewsCategory(category: widget.categoryName);
    }
    final format = DateFormat('MMMM,dd,yyyy');
    @override
    void initState() {
      super.initState();
      categoriesController.getNewsCategory(category: widget.categoryName);
    }
    @override
    Widget build(BuildContext context) {
      final height = MediaQuery.sizeOf(context).height * 1;
      final width = MediaQuery.sizeOf(context).width * 1;
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.categoryName),
        ),
        body:
        RefreshIndicator(
          onRefresh: refresh,
          child: Column(
            children: [
              Expanded(
                child: Obx(() {
                  if (categoriesController.articles.isEmpty) {
                    return categoriesController.isLoading.value
                        ? Center(child: CircularProgressIndicator())
                        : Center(child: Text("No data available"));
                  } else {
                    return ListView.builder(
                      controller: categoriesController.scrollController,
                      scrollDirection: Axis.vertical,
                      itemCount: categoriesController.articles.length +
                          (categoriesController.hasMore.value ? 1 : 0),
                      itemBuilder: (context, index) {
                        if(index==categoriesController.articles.length) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Center(child: CircularProgressIndicator(),),
                          );
                        }
                          var data = categoriesController.articles[index];
                          DateTime dateTime = DateTime.parse(data.publishedAt.toString());
                          return Padding(
                            padding:  EdgeInsets.only(bottom: 15,left: 10,right: 10),
                            child: InkWell(
                              onTap: (){Get.to(()=>ArticleScreen(),arguments: data);
                              },
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: data.urlToImage != null &&
                                        data.urlToImage!.isNotEmpty ?
                                    CachedNetworkImage(
                                      imageUrl: data.urlToImage.toString(),
                                      fit: BoxFit.cover,
                                      height: height * 0.18,
                                      width: width * 0.3,
                                      placeholder: (context, url) => spinkit2,
                                      errorWidget: (context, url, error) =>
                                          Icon(Icons.error, color: Colors.red,),
                                    ) : Icon(
                                        Icons.broken_image, size: 50, color: Colors.grey),
                                  ),
                                  Expanded(child: Container(height: height * 0.18,
                                    padding: EdgeInsets.only(left: 15),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      child: Column(
                                        children: [
                                          Text(data.title.toString(), maxLines: 3,
                                            style: GoogleFonts.poppins(fontSize: 15,
                                                color: Colors.black54,
                                                fontWeight: FontWeight.w700),),
                                          Spacer(),
                                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(data.source!.name.toString(),
                                                  style: GoogleFonts.poppins(fontSize: 13,
                                                      color: Colors.blue,
                                                      fontWeight: FontWeight.w600),),
                                              ),
                                              Text(format.format(dateTime),
                                                style: GoogleFonts.poppins(fontSize: 15,
                                                    color: Colors.black54,
                                                    fontWeight: FontWeight.w500),),
                                            ],)
                                        ],
                                      ),
                                    ),))
                                ],
                              ),
                            ),
                          );
                        }
                
                
                    );
                  }
                },),
              ),
            ],
          ),
        ),);
    }}
  const spinkit2 = SpinKitFadingCircle(
    color: Colors.amber,
    size: 50.0,
  );


