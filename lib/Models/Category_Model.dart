import 'package:news/Core/Image_Manager/Image_Manager.dart';

class CategoryModel{
  String id;
  String title;
  String imagepath;
  CategoryModel({required this.id,required this.title, required this.imagepath});
 static List<CategoryModel>Categories=[
    CategoryModel(id: "general", title:"General" , imagepath: ImageManager.general),
    CategoryModel(id: "business", title: "Business", imagepath: ImageManager.busniess),
    CategoryModel(id: "sports", title: "Sports", imagepath: ImageManager.sport),
    CategoryModel(id: "technology", title: "Technology", imagepath: ImageManager.technology),
    CategoryModel(id: "science", title: "Science", imagepath: ImageManager.science),
    CategoryModel(id: "Health", title: "Health", imagepath: ImageManager.helth),
    CategoryModel(id: "entertainment", title: "Entertainment", imagepath: ImageManager.entertainment),
  ];
}