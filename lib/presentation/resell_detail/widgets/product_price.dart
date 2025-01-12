import 'package:flutter/material.dart';
import 'package:testing/core/configs/theme/app_colors.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';

class ProductPrice extends StatelessWidget {
  final ResellEntity productEntity;
  const ProductPrice({required this.productEntity, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        "RM ${productEntity.price}",
        style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
            fontSize: 20),
      ),
    );
  }
}
