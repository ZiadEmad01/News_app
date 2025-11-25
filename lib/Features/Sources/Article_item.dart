import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news/Api/models/Article_Response/Article.dart';
import 'package:news/Core/Bottom_sheet/Bottom_sheet.dart';
import 'package:news/Core/ColorsManager/Colors_Manager.dart';

class ArticleItem extends StatelessWidget {
  ArticleItem({
    super.key,
    required this.article,
  });

  final Article article;


  String getDateOnly(String? fullDate) {
    if (fullDate == null || fullDate.isEmpty) return "";
    return fullDate.split("T")[0];
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) {
            return FractionallySizedBox(
              heightFactor:1.5,
              child: ArticleBottomSheet(article: article),
            );
          },
        );

      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: ColorsManager.white, width: 2),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Padding(
          padding: REdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: Image.network(
                  article.urlToImage ?? "",
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 180.h,
                ),
              ),
              SizedBox(height: 16.h),
      
              /// عنوان الخبر
              Text(
                article.title ?? "",
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: ColorsManager.white,
                ),
              ),
      
              SizedBox(height: 16.h),
      
              /// الكاتب + التاريخ بدون وقت
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "By: ${article.author ?? "Unknown"}",
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: ColorsManager.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
      
                  SizedBox(width: 8.w),
      
                  /// التاريخ فقط
                  Text(
                    getDateOnly(article.publishedAt),
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: ColorsManager.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
