
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:news_article/view_model/controllers/splash_controller.dart';
import 'package:get/get.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  SplashController splashController = Get.put(SplashController());
  @override
  void initState() {
    super.initState();
    splashController.timer();
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height*1;
    final width = MediaQuery.of(context).size.width*1;
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset('assets/images/appiconnone.png',
            fit: BoxFit.cover,
            height: height*0.37,
            width: width*1,),
          Text(textAlign: TextAlign.center,'TOP HEADLINE',style: GoogleFonts.poppins(fontSize: 15,fontWeight: FontWeight.bold),),
          SizedBox(height: height * 0.05,),
          SpinKitRing(
            color: Colors.blue,
            size: 40,
          )
        ],
      ),
    );
  }
}
