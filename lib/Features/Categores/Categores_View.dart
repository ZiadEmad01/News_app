import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news/Core/ColorsManager/Colors_Manager.dart';
import 'package:news/Features/Categores/Category_Item.dart';
import 'package:news/Models/Category_Model.dart';

class CategoresView extends StatefulWidget {
  const CategoresView({super.key,} );
  @override
  State<CategoresView> createState() => _CategoresViewState();
}

class _CategoresViewState extends State<CategoresView> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  REdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Good Morning \nHere is Some News For You",
            style: Theme.of(context).textTheme.titleLarge,
          ),
          SizedBox(height: 16.h),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) =>
                  CategoryItem(catgory: CategoryModel.Categories[index]),
              separatorBuilder: (context, index) => SizedBox(height: 16.h),
              itemCount: CategoryModel.Categories.length,
            ),
          ),
        ],
      ),
    );
  }
}
