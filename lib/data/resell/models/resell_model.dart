import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';

class ResellModel {
  final String categoryId;

  final Timestamp createdDate;

  final List<String> images;
  final num price;
  final String productId;

  final String title;
  final String seller;

  ResellModel(
      {required this.categoryId,
      required this.createdDate,
      required this.images,
      required this.price,
      required this.productId,
      required this.title,
      required this.seller});

  factory ResellModel.fromMap(Map<String, dynamic> map) {
    return ResellModel(
      categoryId: map['categoryId'] as String,
      seller: map['seller'] as String,
      //

      createdDate: map['createdDate'] as Timestamp,
      //

      images: List<String>.from(
        map['images'].map((e) => e.toString()),
      ),
      //
      price: map['price'] as num,
      //

      productId: map['productId'] as String,

      title: map['title'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoryId': categoryId,
      'createdDate': createdDate,
      'images': images.map((e) => e.toString()).toList(),
      'price': price,
      'productId': productId,
      'title': title,
      'seller': seller
    };
  }
}

extension ResellXModel on ResellModel {
  ResellEntity toEntity() {
    return ResellEntity(
        categoryId: categoryId,
        createdDate: createdDate,
        images: images,
        price: price,
        productId: productId,
        title: title,
        seller: seller);
  }
}

extension ResellXEntity on ResellEntity {
  ResellModel fromEntity() {
    return ResellModel(
        categoryId: categoryId,
        createdDate: createdDate,
        images: images,
        price: price,
        productId: productId,
        seller: seller,
        title: title);
  }
}
