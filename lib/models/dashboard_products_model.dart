import 'dart:convert';

class DashboardProductsModel {
    final bool status;
    final String message;
    final String currency;
    final List<FeaturedProduct> marketPrices;
    final List<FeaturedProduct> featuredProducts;

    DashboardProductsModel({
        required this.status,
        required this.message,
        required this.currency,
        required this.marketPrices,
        required this.featuredProducts,
    });

    factory DashboardProductsModel.fromJson(String str) => DashboardProductsModel.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory DashboardProductsModel.fromMap(Map<String, dynamic> json) => DashboardProductsModel(
        status: json["status"] == true || json["status"] == 1 || json["status"] == "1",
        message: json["message"]?.toString() ?? '',
        currency: json["currency"]?.toString() ?? '',
        marketPrices: _parseProducts(json["market_prices"]),
        featuredProducts: _parseProducts(json["featured_products"]),
    );

    Map<String, dynamic> toMap() => {
        "status": status,
        "message": message,
        "currency": currency,
        "market_prices": List<dynamic>.from(marketPrices.map((x) => x.toJson())),
        "featured_products": List<dynamic>.from(featuredProducts.map((x) => x.toJson())),
    };
}

List<FeaturedProduct> _parseProducts(dynamic value) {
  final Iterable<dynamic> items = value is List
      ? value
      : value is Map
          ? value.values
          : const [];
  return items
      .whereType<Map>()
      .map((item) => FeaturedProduct.fromMap(Map<String, dynamic>.from(item)))
      .toList();
}

class FeaturedProduct {
    final dynamic productSlNo;
    final dynamic productCode;
    final dynamic productName;
    final dynamic productCategoryId;
    final dynamic productSellingPrice;
    final dynamic unitId;
    final dynamic imageName;
    final dynamic productCategoryName;
    final dynamic brandName;
    final dynamic unitName;
    final dynamic currentStock;
    final dynamic productWholesaleRate;
    final dynamic productMinimumSellingPrice;
    final dynamic imageUrl;
    final dynamic currency;

    FeaturedProduct({
        required this.productSlNo,
        required this.productCode,
        required this.productName,
        required this.productCategoryId,
        required this.productSellingPrice,
        required this.unitId,
        required this.imageName,
        required this.productCategoryName,
        required this.brandName,
        required this.unitName,
        required this.currentStock,
        required this.productWholesaleRate,
        required this.productMinimumSellingPrice,
        required this.imageUrl,
        required this.currency,
    });

    factory FeaturedProduct.fromJson(String str) => FeaturedProduct.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory FeaturedProduct.fromMap(Map<String, dynamic> json) => FeaturedProduct(
        productSlNo: json["Product_SlNo"],
        productCode: json["Product_Code"],
        productName: json["Product_Name"],
        productCategoryId: json["ProductCategory_ID"],
        productSellingPrice: json["Product_SellingPrice"],
        unitId: json["Unit_ID"],
        imageName: json["image_name"],
        productCategoryName: json["ProductCategory_Name"],
        brandName: json["brand_name"],
        unitName: json["Unit_Name"],
        currentStock: json["current_stock"],
        productWholesaleRate: json["Product_WholesaleRate"],
        productMinimumSellingPrice: json["Product_MinimumSellingPrice"],
        imageUrl: json["image_url"],
        currency: json["currency"],
    );

    Map<String, dynamic> toMap() => {
        "Product_SlNo": productSlNo,
        "Product_Code": productCode,
        "Product_Name": productName,
        "ProductCategory_ID": productCategoryId,
        "Product_SellingPrice": productSellingPrice,
        "Unit_ID": unitId,
        "image_name": imageName,
        "ProductCategory_Name": productCategoryName,
        "brand_name": brandName,
        "Unit_Name": unitName,
        "current_stock": currentStock,
        "Product_WholesaleRate": productWholesaleRate,
        "Product_MinimumSellingPrice": productMinimumSellingPrice,
        "image_url": imageUrl,
        "currency": currency,
    };
}
