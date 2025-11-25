import 'package:flutter/material.dart';
import 'package:news/Core/RouteManager/Route_Manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 3),(){
Navigator.pushReplacementNamed(context, RouteManager.home);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Column(
       mainAxisAlignment: MainAxisAlignment.center,
       children: [
         Image(image: AssetImage("assets/images/news_logo.png")),
       ],
     ),
    );
  }
}
