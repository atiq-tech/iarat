
import 'package:flutter/material.dart';
import 'package:iarat/api_services/api_service.dart';
import 'package:iarat/models/categories_model.dart';

class CategoriesProvider extends ChangeNotifier{

  List<CategoriesModel> categoriesList = [];
  static bool isCategoriesloading = false;
  List<Category> get categoryItems =>
      categoriesList.expand((model) => model.categories).toList();

  List<String> get categoryNames => [
        'All',
        ...categoryItems
            .map((category) => category.productCategoryName?.toString().trim() ?? '')
            .where((name) => name.isNotEmpty)
            .toSet(),
      ];

  Future<void> getCategories() async {
    final result = await ApiService.fetchCategories();
    categoriesList = result;
    off();
    notifyListeners();
  }
  off(){
    Future.delayed(const Duration(seconds: 1),() {
      print('offff');
      isCategoriesloading = false;
      notifyListeners();
    },);
  }
  on(){
    print('onnn');
    isCategoriesloading = true;
    notifyListeners();
  }
}
