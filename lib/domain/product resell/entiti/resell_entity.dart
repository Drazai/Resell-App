import 'package:cloud_firestore/cloud_firestore.dart';

class ResellEntity {
  final String categoryId;
  final Timestamp createdDate;
  final List<String> images;
  final num price;
  final String productId;
  final String title;
  final String seller;

  ResellEntity(
      {required this.categoryId,
      required this.createdDate,
      required this.images,
      required this.price,
      required this.productId,
      required this.title,
      required this.seller});
}
