import 'package:flutter/material.dart';
import 'package:news/Features/Categores/Categores_View.dart';
import 'package:news/Features/Sources/Sourses_View.dart';
import 'package:news/Models/Category_Model.dart';

class HomeViewSwitchProviders extends ChangeNotifier{
  String title="Home";
Widget Homeview=CategoresView();
void gotoSourceView(CategoryModel category)
{
title=category.title;
  Homeview =SoursesView(category: category,);
  notifyListeners();
}

  void gotoCategory(){
  Homeview=CategoresView();
  title="Home";
  notifyListeners();
  }
}