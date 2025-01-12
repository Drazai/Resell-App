import 'package:flutter/material.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';

class ProductTitle extends StatelessWidget {
  final ResellEntity productEntity;
  const ProductTitle({required this.productEntity, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        productEntity.title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 41),
      ),
    );
  }
}
