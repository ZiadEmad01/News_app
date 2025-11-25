import 'package:flutter/cupertino.dart';
import 'package:news/Api/Api_Service/Api_service.dart';
import 'package:news/Api/models/Sourcess_respones/Source.dart';
import 'package:news/Api/models/Sourcess_respones/Sourcess_Respones.dart';
import 'package:news/Models/Category_Model.dart';

class SourceViewModel extends ChangeNotifier {
  List<Source> Sourses = [];
  bool isLoading = false;
  String? errorMessage;
 Future<void> LoadSources(CategoryModel category) async {
    isLoading = true;
    notifyListeners();
    var result = await ApiService.getSources(category);
    isLoading=false;
    notifyListeners();
    result.fold((message) {
      errorMessage=message;
    }, (sourcesList) {
      Sourses=sourcesList;
    });
    notifyListeners();
  }
}
