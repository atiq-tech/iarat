import 'package:dio/dio.dart';
import 'package:iarat/models/area_model.dart';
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

//   //==================get_user_routes List=======================
//   static fetchRoutes(String? districtId) async {
//     SharedPreferences? sharedPreferences;
//     sharedPreferences = await SharedPreferences.getInstance();
//     String link = "${baseUrl}get_user_routes";
//     try {
//       Response response = await Dio().post(link,
//        data: {
//              "districtId": districtId,
//           },
//           options: Options(headers: {
//             "Content-Type": "application/json",
//             'Cookie': 'ci_session=${sharedPreferences.getString("sessionId")}',
//           }));
//       var item = response.data;
//       print("get_routes=======$item");
//       return List.from(item).map((e) => RoutesModel.fromMap(e)).toList();
//     } catch (e) {
//       print(e);
//     }
//     return null;
//   }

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
