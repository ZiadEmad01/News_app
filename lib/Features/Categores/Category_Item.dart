import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/Models/Category_Model.dart';
import 'package:news/Providers/Home_view_switch/Home_view_switch_provider.dart';
import 'package:provider/provider.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.catgory});
final CategoryModel catgory;
  @override
  Widget build(BuildContext context) {
    var SwitchProvider=Provider.of<HomeViewSwitchProviders>(context);
    return InkWell(
      onTap: ()
      {
        SwitchProvider.gotoSourceView(catgory);
      },
      child: Container(
        width: 363.w,
        height: 198.04.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          image: DecorationImage(image: AssetImage(catgory.imagepath),fit: BoxFit.fill)
        ),
      ),
    );

  }
}
