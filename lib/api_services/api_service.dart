import 'package:dio/dio.dart';
import 'package:iarat/auth/auth_session.dart';
import 'package:iarat/models/area_model.dart';
import 'package:iarat/models/categories_model.dart';
import 'package:iarat/models/dashboard_products_model.dart';
import 'package:iarat/utils/base_url.dart';


class ApiService{
  static Future<Response<dynamic>> logoutCustomer({
    required String token,
  }) async {
    return Dio().get(
      customerLogout,
      options: Options(
        headers: {'Authorization': 'Bearer $token'},
      ),
    );
  }

  static Future<Response<dynamic>> loginCustomer({
    required String username,
    required String password,
  }) async {
    return Dio().post(
      customerLogin,
      data: {'username': username, 'password': password},
      options: Options(headers: {'Content-Type': 'application/json'}),
    );
  }

  static Future<Response<dynamic>> registerCustomer({
    required String name,
    required String address,
    required String mobile,
    required dynamic areaId,
    required String username,
    required String password,
  }) async {
    return Dio().post(
      customerRegister,
      data: {
        'name': name,
        'address': address,
        'mobile': mobile,
        'area_id': areaId,
        'username': username,
        'password': password,
      },
      options: Options(
        headers: {'Content-Type': 'application/json'},
      ),
    );
  }

   //==================Product List =======================
  static fetchArea() async {
    try {
      Response response = await Dio().post(area,
         options: Options(headers: {
            "Content-Type": "application/json",
          }));
      var item = response.data;
     return List.from(item).map((e) => AreaModel.fromMap(e)).toList();
    } catch (e) {
      print(e);
    }
    return null;
  }

  //==================get_categories=======================
  static Future<List<CategoriesModel>> fetchCategories() async {
    final token = await AuthSession.getToken();
    if (token == null || token.isEmpty) return [];

    try {
      final Response<dynamic> response = await Dio().post(categories,
          options: Options(headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token",
          }));
      final item = response.data;
      if (item is List) {
        return item
            .whereType<Map>()
            .map((e) => CategoriesModel.fromMap(Map<String, dynamic>.from(e)))
            .toList();
      }
      if (item is Map && item['categories'] is List) {
        return [CategoriesModel.fromMap(Map<String, dynamic>.from(item))];
      }
    } catch (e) {
      print(e);
    }
    return [];
  }

  
    //==================get_categories=======================
  static Future<List<DashboardProductsModel>> fetchDashboardProducts(String? categoryId,marketLimit,featuredLimit) async {
    final token = await AuthSession.getToken();
    if (token == null || token.isEmpty) return [];

    try {
      final Response<dynamic> response = await Dio().post(dashboardProducts,
         data: {
          "categoryId": categoryId,
          "marketLimit": marketLimit,
          "featuredLimit": featuredLimit
         },
          options: Options(headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $token",
          }));
      final item = response.data;
      if (item is List) {
        return item
            .whereType<Map>()
            .map((e) => DashboardProductsModel.fromMap(Map<String, dynamic>.from(e)))
            .toList();
      }
      if (item is Map) {
        final data = item['data'];
        if (data is List) {
          return data
              .whereType<Map>()
              .map((e) => DashboardProductsModel.fromMap(Map<String, dynamic>.from(e)))
              .toList();
        }
        if (data is Map &&
            (data.containsKey('market_prices') || data.containsKey('featured_products'))) {
          return [DashboardProductsModel.fromMap(Map<String, dynamic>.from(data))];
        }
        if (item.containsKey('market_prices') || item.containsKey('featured_products')) {
          return [DashboardProductsModel.fromMap(Map<String, dynamic>.from(item))];
        }
      }
    } catch (e) {
      print(e);
    }
    return [];
  }

//   //==================get_user_districts List=======================
//   static fetchAllArea() async {
//     try {
//       String url = "${baseUrl}get_user_districts";
//       Response response = await Dio().post(url,
//           options: Options(headers: {
//             "Content-Type": "application/json",
//           }));
//       var data = response.data;
//       return List.from(data).map((e) => AreaModel.fromMap(e)).toList();
//     } catch (e) {
//       print(e);
//     }
//     return null;
//   }
}
