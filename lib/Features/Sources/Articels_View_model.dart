import 'package:flutter/material.dart';
import 'package:news/Api/Api_Service/Api_service.dart';
import 'package:news/Api/models/Article_Response/Article.dart';
import 'package:news/Api/models/Sourcess_respones/Source.dart';

class ArticelsViewModel extends ChangeNotifier {
  List<Article> articles = [];
  bool isLoading = false;
  String? errorMessage;
  void LoadArticle(Source source) async {
    isLoading = true;
    notifyListeners();
    var result = await ApiService.getArticles(source);
    isLoading=false;
    notifyListeners();
    result.fold((message) {
      errorMessage=message;
    }, (aricleList) {
      articles=aricleList;
    });
    notifyListeners();
  }
}
