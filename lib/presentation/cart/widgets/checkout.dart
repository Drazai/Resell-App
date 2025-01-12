import 'package:flutter/material.dart';
import 'package:testing/common/helper/cart/cart.dart';
import 'package:testing/common/helper/navigator/app_navigator.dart';
import 'package:testing/common/widgets/button/app_button.dart';
import 'package:testing/core/configs/theme/app_colors.dart';
import 'package:testing/presentation/cart/pages/checkout.dart';

import '../../../domain/order/entities/product_ordered.dart';

class Checkout extends StatelessWidget {
  final List<ProductOrderedEntity> products;
  const Checkout({required this.products, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: MediaQuery.of(context).size.height / 3.9,
      color: AppColors.background,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Subtotal',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              Text(
                '\RM ${CartHelper.calculateCartSubtotal(products).toString()}',
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              )
            ],
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Shipping Fee',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              Text(
                'RM 4.00',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              )
            ],
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Platform Fee',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              Text(
                'RM 2.20',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              )
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              Text(
                '\RM ${CartHelper.calculateCartSubtotal(products) + 6.20}',
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              )
            ],
          ),
          BasicAppButton(
            onPressed: () {
              AppNavigator.push(
                  context,
                  CheckOutPage(
                    products: products,
                  ));
            },
            title: 'Checkout',
          )
        ],
      ),
    );
  }
}
