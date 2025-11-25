import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:news/Api/models/Article_Response/Article.dart';
import 'package:news/Api/models/Article_Response/Article_Response.dart';
import 'package:news/Models/Category_Model.dart';
import 'package:http/http.dart' as http;
import '../models/Sourcess_respones/Sourcess_Respones.dart';
import 'package:news/Api/models/Sourcess_respones/Source.dart';

class ApiService {
  static const String baseUrl = "newsapi.org";
  static const String Apikey = "0b6144e0afe2432c8128457529c21290";
  static const String sourceEndPointSourses = "/v2/top-headlines/sources";
  static const String sourceEndPointAricles = "/v2/everything";
  static Future<Either<String, List<Source>>> getSources(
    CategoryModel category,
  ) async {
    Uri url = Uri.https(baseUrl, sourceEndPointSourses, {
      "apiKey": Apikey,
      "category": category.id,
    });
    try {
      var serverResponse = await http.get(url);
      var json = jsonDecode(serverResponse.body);
      SourcesResponse sourcessRespones = SourcesResponse.fromJson(json);
      if (sourcessRespones.status == "error") {
        return left(sourcessRespones.message ?? '');
      } else {
        return right(sourcessRespones.sources ?? []);
      }
    } catch (exception) {
      if (exception is SocketException) {
        return left("No Internet connection 😑");
      } else if (exception is HttpException) {
        return left("Couldn't find the post 😱");
      } else {
        return left("Bad response format 👎");
      }
    }
  }

  /////////////////////////////////////////////////////////////////////////
  static Future<Either<String, List<Article>>> getArticles(Source source,[String?searchKey])async {
    Map<String,dynamic>params={
      "apiKey": Apikey,
      "sources": source.id,
    };
    if (searchKey != null && searchKey.isNotEmpty) {
      params.remove("sources");
      params["q"] = searchKey;
    }
    Uri url = Uri.https(baseUrl, sourceEndPointAricles, params);
    try {
      var serverResponse = await http.get(url);
      var json = jsonDecode(serverResponse.body);
      ArticleResponse articleResponse = ArticleResponse.fromJson(json);
      if (articleResponse.status == "error") {
        return left(articleResponse.message ?? '');
      } else {
        return right(articleResponse.articles ?? []);
      }
    } catch (exception) {
      if (exception is SocketException) {
        return left("No Internet connection 😑");
      } else if (exception is HttpException) {
        return left("Couldn't find the post 😱");
      } else {
        return left("Bad response format 👎");
      }
    }
  }
}
