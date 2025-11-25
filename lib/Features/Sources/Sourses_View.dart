import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news/Api/Api_Service/Api_service.dart';
import 'package:news/Api/models/Article_Response/Article.dart';
import 'package:news/Api/models/Sourcess_respones/Source.dart';
import 'package:news/Core/ColorsManager/Colors_Manager.dart';
import 'package:news/Features/Sources/Articels_View_model.dart';
import 'package:news/Features/Sources/Source_View_model.dart';
import 'package:news/Features/Sources/Article_item.dart';
import 'package:news/Models/Category_Model.dart';
import 'package:provider/provider.dart';

class SoursesView extends StatefulWidget {
  SoursesView({super.key,required this.category});
  final CategoryModel category;

  @override
  State<SoursesView> createState() => _SoursesViewState();
}

class _SoursesViewState extends State<SoursesView> {
  late SourceViewModel sourceViewModel;
  late ArticelsViewModel articelsViewModel;
  @override
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
fetchData();
  }
  void fetchData()async{
    sourceViewModel=SourceViewModel();
    articelsViewModel=ArticelsViewModel();
    await sourceViewModel.LoadSources(widget.category);
    articelsViewModel.LoadArticle(sourceViewModel.Sourses[0]);
  }
  Widget build(BuildContext context) {
    return MultiProvider(
providers: [
  ChangeNotifierProvider.value(value: sourceViewModel ,),
  ChangeNotifierProvider.value(value: articelsViewModel,),
],
      child: Column(
        children: [
          Consumer<SourceViewModel>(builder: (context,sourceViewModel,child){
            if(sourceViewModel.isLoading){
return Center(child: CircularProgressIndicator(),);
            }
            if(sourceViewModel.errorMessage!=null){
return Center(child: Text(sourceViewModel.errorMessage!,style: TextStyle(color: ColorsManager.white),),);
            }
              return  DefaultTabController(
                  length: sourceViewModel.Sourses.length,
                  child: TabBar(
                    onTap: (index)
                    {
                      articelsViewModel.LoadArticle(sourceViewModel.Sourses[index]);
                    },
                    isScrollable: true,

                    indicatorColor: ColorsManager.white,
                    tabAlignment: TabAlignment.start,
                    dividerColor: Colors.transparent,
                    labelStyle: GoogleFonts.inter(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: ColorsManager.white,
                    ),
                    unselectedLabelStyle: GoogleFonts.inter(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: ColorsManager.white,
                    ),
                    tabs: sourceViewModel.Sourses.map((Source) => Tab(text: Source.name)).toList(),
                  ),
                );

          }),
          Consumer<ArticelsViewModel>(builder: (context,sourceViewModel,child){
            if(articelsViewModel.isLoading){
              return Center(child: CircularProgressIndicator(),);
            }
            if(articelsViewModel.errorMessage!=null){
              return Center(child: Text(articelsViewModel.errorMessage!,style: TextStyle(color: ColorsManager.white),),);
            }
            List<Article>articles=articelsViewModel.articles;
            return Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 16),
                  itemBuilder: (context, index) =>
                      ArticleItem(article:articles[index] ),
                  separatorBuilder: (context, index) => SizedBox(height: 16.h),
                  itemCount: articelsViewModel.articles.length,
                ),
              );

          }),
        ],
      ),
    );
  }
}
