import 'package:flutter/material.dart';
import 'package:iarat/api_services/api_service.dart';
import 'package:iarat/models/area_model.dart';

class AreaProvider extends ChangeNotifier{

  List<AreaModel> areaList = [];
  static bool isArealoading = false;
  getArea() async {
    areaList = await ApiService.fetchArea();
    off();
    notifyListeners();
  }
  off(){
    Future.delayed(const Duration(seconds: 1),() {
      print('offff');
      isArealoading = false;
      notifyListeners();
    },);
  }
  on(){
    print('onnn');
    isArealoading = true;
    notifyListeners();
  }
}