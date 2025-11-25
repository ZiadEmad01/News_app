import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news/Core/RouteManager/Route_Manager.dart';
import 'package:news/Features/Categores/Categores_View.dart';
import 'package:news/Features/Screens/Home_Screen.dart';
import 'package:news/Features/Screens/Search_Screen.dart';
import 'package:news/Features/Screens/Splash_Screen.dart';
import 'package:news/Features/Sources/Sourses_View.dart';

class Routers {
  static Route? router(RouteSettings settinge) {
    switch (settinge.name) {
      case RouteManager.splash:
        {
          return CupertinoPageRoute(builder: (context) => SplashScreen());
        }
    }
    switch (settinge.name) {
      case RouteManager.home:
        {
          return CupertinoPageRoute(builder: (context) => HomeScreen());
        }
    }
    switch (settinge.name) {
      case RouteManager.search:
        {
          return CupertinoPageRoute(builder: (context) => SearchScreen());
        }
    }
  }
}