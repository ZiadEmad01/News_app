import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/Config/Theme/Theme_Manager.dart';
import 'package:news/Core/RouteManager/Route_Manager.dart';
import 'package:news/Core/RouteManager/Routers.dart';
import 'package:news/Providers/Home_view_switch/Home_view_switch_provider.dart';
import 'package:provider/provider.dart';

void main()
{
runApp(ChangeNotifierProvider(
  create: (context)=>HomeViewSwitchProviders(),
    child: News()));
}
class News extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context,_)=> MaterialApp(
        onGenerateRoute: Routers.router,
      initialRoute: RouteManager.splash,
      debugShowCheckedModeBanner: false,
        theme: ThemeManager.Light,
        darkTheme: ThemeManager.Dark,
        themeMode: ThemeMode.dark,
    ),
    );

  }

}