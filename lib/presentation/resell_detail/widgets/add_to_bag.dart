import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/common/bloc/button/button_state_cubit.dart';
import 'package:testing/common/helper/navigator/app_navigator.dart';
import 'package:testing/common/helper/product/product_price.dart';
import 'package:testing/common/widgets/button/basic_reactive_button.dart';
import 'package:testing/data/order/models/add_to_cart_req.dart';
import 'package:testing/domain/order/usecases/add_to_cart.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';
import 'package:testing/presentation/cart/pages/cart.dart';

import '../../../common/bloc/button/button_state.dart';

class AddToBag extends StatelessWidget {
  final ResellEntity productEntity;
  const AddToBag({required this.productEntity, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ButtonStateCubit, ButtonState>(
      listener: (context, state) {
        if (state is ButtonSuccessState) {
          AppNavigator.push(context, const CartPage());
        }
        if (state is ButtonFailureState) {
          var snackbar = SnackBar(
            content: Text(state.errorMessage),
            behavior: SnackBarBehavior.floating,
          );
          ScaffoldMessenger.of(context).showSnackBar(snackbar);
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: BasicReactiveButton(
          onPressed: () {
            context.read<ButtonStateCubit>().execute(
                usecase: AddToCartUseCase(),
                params: AddToCartReq(
                  productId: productEntity.productId,
                  productTitle: productEntity.title,
                  productPrice: productEntity.price.toDouble(),
                  productImage: productEntity.images[0],
                  totalPrice:
                      ProductPriceHelper.provideCurrentPrice(productEntity),
                  createdDate: DateTime.now().toString(),
                ));
          },
          content: const Text(
            'Add to Bag', // Text to display
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.white,
              fontSize: 14,
            ),
            textAlign: TextAlign.center, // Ensures the text is centered
          ),
        ),
      ),
    );
  }
}
