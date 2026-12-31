// To read and write JSON:
//
//   final categoriesModel = CategoriesModel.fromRawJson(json);
//   final json = categoriesModel.toRawJson();

import 'dart:convert';

class CategoriesModel {
    final bool status;
    final String message;
    final List<Category> categories;

    CategoriesModel({
        required this.status,
        required this.message,
        required this.categories,
    });

    factory CategoriesModel.fromJson(String str) => CategoriesModel.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory CategoriesModel.fromMap(Map<String, dynamic> json) => CategoriesModel(
        status: json["status"] == true || json["status"] == 1 || json["status"] == "1",
        message: json["message"]?.toString() ?? '',
        categories: (json["categories"] as List? ?? const [])
            .whereType<Map>()
            .map((x) => Category.fromMap(Map<String, dynamic>.from(x)))
            .toList(),
    );

    Map<String, dynamic> toMap() => {
        "status": status,
        "message": message,
        "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
    };
}

class Category {
    final dynamic productCategorySlNo;
    final dynamic productCategoryName;
    final dynamic productCategoryDescription;
    final dynamic image;
    final dynamic status;
    final dynamic imageUrl;

    Category({
        required this.productCategorySlNo,
        required this.productCategoryName,
        required this.productCategoryDescription,
        required this.image,
        required this.status,
        required this.imageUrl,
    });

    factory Category.fromJson(String str) => Category.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory Category.fromMap(Map<String, dynamic> json) => Category(
        productCategorySlNo: json["ProductCategory_SlNo"],
        productCategoryName: json["ProductCategory_Name"],
        productCategoryDescription: json["ProductCategory_Description"],
        image: json["image"],
        status: json["status"],
        imageUrl: json["image_url"],
    );

    Map<String, dynamic> toMap() => {
        "ProductCategory_SlNo": productCategorySlNo,
        "ProductCategory_Name": productCategoryName,
        "ProductCategory_Description": productCategoryDescription,
        "image": image,
        "status": status,
        "image_url": imageUrl,
    };
}
