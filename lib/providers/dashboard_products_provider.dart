import 'package:flutter/material.dart';
import 'package:iarat/api_services/api_service.dart';
import 'package:iarat/models/dashboard_products_model.dart';

class DashboardProductsProvider extends ChangeNotifier{

  List<DashboardProductsModel> dashboardProductslist = [];
  List<FeaturedProduct> allMarketPrices = [];
  bool isLoadingAllMarketPrices = false;
  static bool isDashboardProductsloading = false;
  getDashboardProducts(String? categoryId,marketLimit,featuredLimit) async {
    dashboardProductslist = await ApiService.fetchDashboardProducts(categoryId,marketLimit,featuredLimit);
    off();
    notifyListeners();
  }

  Future<void> getAllMarketPrices() async {
    isLoadingAllMarketPrices = true;
    allMarketPrices = [];
    notifyListeners();
    try {
      final response = await ApiService.fetchDashboardProducts(null, '', '5');
      allMarketPrices = response
          .expand((dashboard) => dashboard.marketPrices)
          .toList();
    } catch (_) {
      allMarketPrices = [];
    } finally {
      isLoadingAllMarketPrices = false;
      notifyListeners();
    }
  }

  off(){
    Future.delayed(const Duration(seconds: 1),() {
      print('offff');
      isDashboardProductsloading = false;
      notifyListeners();
    },);
  }
  on(){
    print('onnn');
    isDashboardProductsloading = true;
    notifyListeners();
  }
}
