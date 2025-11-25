import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/Api/models/Article_Response/Article.dart';
import 'package:news/Core/ColorsManager/Colors_Manager.dart';
import 'package:url_launcher/url_launcher.dart';
class ArticleBottomSheet extends StatelessWidget {
  final Article article;

  const ArticleBottomSheet({super.key, required this.article});
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      minChildSize: 0.2,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(16),
                child: Image.network(article.urlToImage??"")),
                SizedBox(height: 16),
                Text(
                  article.title ?? "",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: 12),
                Text(
                  article.description ?? "",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                    color: ColorsManager.black,
                  ),
                ),

                SizedBox(height: 24),
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorsManager.black,
                      foregroundColor: ColorsManager.white,
                      padding: EdgeInsets.symmetric(horizontal: 145, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () async {
                      final url = article.url;

                      if (url == null || url.isEmpty) return;

                      final uri = Uri.parse(url);

                      try {
                        await launchUrl(
                          uri,
                          mode: LaunchMode.externalApplication,
                        );
                      } catch (exception) {
                        print("Launch Error: $exception");
                      }
                    },

                    child: Text(
                      "View Full Article",
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10,)
              ],
            ),
          ),
        );
      },
    );
  }
}
