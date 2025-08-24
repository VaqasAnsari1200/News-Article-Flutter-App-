
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'category_screen.dart';
import 'package:intl/intl.dart';
class ArticleScreen extends StatefulWidget {
  const ArticleScreen({super.key});

  @override
  State<ArticleScreen> createState() => _ArticleScreenState();
}
class _ArticleScreenState extends State<ArticleScreen> {
  final article = Get.arguments;
  @override
  Widget build(BuildContext context) {
    final format = DateFormat('MMMM,dd,yyyy');
    DateTime dateTime = DateTime.parse(article.publishedAt.toString());
    final height = MediaQuery.sizeOf(context).height * 1;
    final width = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
        ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: article.urlToImage != null &&
            article.urlToImage!.isNotEmpty ?
            CachedNetworkImage(
              imageUrl: article.urlToImage!,
              fit: BoxFit.cover,
              height: height * 0.3,
              width: width,
              placeholder: (context, url) =>
              const Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) =>
              const Icon(Icons.error, color: Colors.red),
            ) : Icon(
            Icons.broken_image, size: 50, color: Colors.grey),
        ),
        
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 20),
              child: Column(
                children: [
                  Text(article.title,style: GoogleFonts.poppins(fontWeight: FontWeight.bold,fontSize: 18),),
                  SizedBox(height: 20,),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(article.source!.name.toString(),
                          style: GoogleFonts.poppins(fontSize: 13,
                              color: Colors.blue,
                              fontWeight: FontWeight.w600),),
                      ),
                      Text(format.format(dateTime),
                        style: GoogleFonts.poppins(fontSize: 15,
                            color: Colors.black54,
                            fontWeight: FontWeight.w500),),
                    ],),
                  SizedBox(height: 20,),
                  Text(article.description),
                  SizedBox(height: 20,),
                  Text(article.content),

                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
