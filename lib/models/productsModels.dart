import 'package:cloud_firestore/cloud_firestore.dart';

class Products {
  String? category;
  String? productName;
  String? detail;
  String? serialCode;
  String? id;
  String? brand;
  int? price;
  int? discountPrice;
  List<dynamic>? imageUrls;
  bool? isOnSale;
  bool? isPopular;
  bool? isFavourite;

  Products({
     this.category,
     this.id,
     this.productName,
     this.detail,
     this.price,
     this.brand,
     this.discountPrice,
     this.serialCode,
     this.imageUrls,
     this.isOnSale,
     this.isFavourite,
     this.isPopular,
  });

  static Future<void> addProducts(Products products) async {
    CollectionReference db = FirebaseFirestore.instance.collection("products");
    Map<String, dynamic> data = {
      "category": products.category,
      "productName": products.productName,
      "id": products.id,
      "detail": products.detail,
      "price": products.price,
      "brand": products.brand,
      "discountPrice": products.discountPrice,
      "serialCode": products.serialCode,
      "imageUrls": products.imageUrls,
      "isOnSale": products.isOnSale,
      "isPopular": products.isPopular,
      "isFavourite": products.isFavourite,
    };
    await db.add(data);
  }

  static Future<void> updateProducts(String id, Products updateproducts) async {
    CollectionReference db = FirebaseFirestore.instance.collection("products");
    Map<String, dynamic> data = {
      "category": updateproducts.category,
      "productName": updateproducts.productName,
      "id": updateproducts.id,
      "detail": updateproducts.detail,
      "price": updateproducts.price,
      "brand": updateproducts.brand,
      "discountPrice": updateproducts.discountPrice,
      "serialCode": updateproducts.serialCode,
      "imageUrls": updateproducts.imageUrls,
      "isOnSale": updateproducts.isOnSale,
      "isPopular": updateproducts.isPopular,
      "isFavourite": updateproducts.isFavourite,
    };
    await db.doc(id).update(data);
  }

  static Future<void> deleteProducts(String id) async {
    CollectionReference db = FirebaseFirestore.instance.collection("products");
    await db.doc(id).delete();
  }
}
