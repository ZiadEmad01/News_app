import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/Core/ColorsManager/Colors_Manager.dart';
import 'package:news/Core/RouteManager/Route_Manager.dart';
import 'package:news/Features/Categores/Categores_View.dart';
import 'package:news/Features/Screens/Home_Drawer.dart';
import 'package:news/Features/Sources/Sourses_View.dart';
import 'package:news/Models/Category_Model.dart';
import 'package:provider/provider.dart';

import '../../Providers/Home_view_switch/Home_view_switch_provider.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    var SwitchProvider=Provider.of<HomeViewSwitchProviders>(context);
    return Scaffold(
        appBar: AppBar(
          title: Text(SwitchProvider.title),
          actions: [
            IconButton(onPressed: (){
              Navigator.pushNamed(context, RouteManager.search);
            }, icon: Icon(Icons.search)),
            SizedBox(width: 10.w),
          ],
        ),
        drawer: HomeDrawer(),
        body:SwitchProvider.Homeview
    );
  }
}