import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news/Core/ColorsManager/Colors_Manager.dart';
import 'package:news/Core/Custum_drop_down/Custum_drop_down.dart';
import 'package:news/Core/RouteManager/Route_Manager.dart';
import 'package:provider/provider.dart';

import '../../Providers/Home_view_switch/Home_view_switch_provider.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key, });
  @override
  Widget build(BuildContext context) {
    var SwitchProvider=Provider.of<HomeViewSwitchProviders>(context);
    return Drawer(
      backgroundColor: ColorsManager.black,
      child: Column(
        children: [
          Container(
            color: ColorsManager.white,
            width: double.infinity.w,
            height: 166.h,
            child: Center(
              child: Text(
                "News App",
                style: GoogleFonts.inter(
                  color: ColorsManager.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 24.sp,
                ),
              ),
            ),
          ),
          SizedBox(height: 16.h,),
          InkWell(
            onTap: (){
SwitchProvider.gotoCategory();
Navigator.pop(context);
            },
            child: Row(children: [
              Icon(Icons.home_outlined,color: ColorsManager.white,size: 30,),
            SizedBox(width: 8,),
              Text("Go To Home",style: GoogleFonts.inter(fontWeight: FontWeight.bold,color: ColorsManager.white,fontSize: 20.sp),),
            ],),
          ),
          SizedBox(height: 8.h,),
          Divider(
            indent: 12,
            endIndent: 12,
          ),
          SizedBox(height: 16.h,),
          Column(
            children: [
              Row(
          children: [
            Icon(Icons.format_paint_outlined,color: ColorsManager.white,size: 30,),
            SizedBox(width: 8.w,),
            Text("Theme",style: GoogleFonts.inter(fontWeight: FontWeight.bold,color: ColorsManager.white,fontSize: 20.sp),),
          ],
              ),
              CustumDropdownItems(label: "Dark", selectedItem: "Dark", menuItems: ["Light","Dark"]),
              SizedBox(height: 16.h,),
              Divider(
                indent: 12,
                endIndent: 12,
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Column(
            children: [
              Row(
                children: [
                  Icon(Icons.language_outlined,color: ColorsManager.white,size: 30,),
                  SizedBox(width: 8.w,),
                  Text("Language",style: GoogleFonts.inter(fontWeight: FontWeight.bold,color: ColorsManager.white,fontSize: 20.sp),),
                ],
              ),
            CustumDropdownItems(label: "English", selectedItem: "English", menuItems: ["English","عربي"]),
              SizedBox(height: 16.h,),
              Divider(
                indent: 12,
                endIndent: 12,
              ),
            ],
          )
        ],
      ),
    );
  }
}
