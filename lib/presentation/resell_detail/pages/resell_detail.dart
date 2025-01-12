import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/common/bloc/button/button_state_cubit.dart';
import 'package:testing/common/widgets/appbar/app_bar.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';
import 'package:testing/presentation/resell_detail/bloc/favourite_icon_cubit.dart';
import 'package:testing/presentation/resell_detail/widgets/add_to_bag.dart';
import 'package:testing/presentation/resell_detail/widgets/favourite_button.dart';
import 'package:testing/presentation/resell_detail/widgets/product_images.dart';
import 'package:testing/presentation/resell_detail/widgets/product_price.dart';
import 'package:testing/presentation/resell_detail/widgets/product_title.dart';
import 'package:testing/presentation/resell_detail/widgets/user_product.dart';

class ResellDetailPage extends StatelessWidget {
  final ResellEntity resellEntity;
  const ResellDetailPage({super.key, required this.resellEntity});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ButtonStateCubit()),
        BlocProvider(
            create: (context) =>
                FavouriteIconCubit()..isFavorite(resellEntity.productId))
      ],
      child: Scaffold(
        appBar: BasicAppbar(
          hideBack: false,
          action: FavouriteButton(
            productEntity: resellEntity,
          ),
        ),
        bottomNavigationBar: AddToBag(
          productEntity: resellEntity,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductImages(
                productEntity: resellEntity,
              ),
              const SizedBox(
                height: 10,
              ),
              ProductTitle(
                productEntity: resellEntity,
              ),
              const SizedBox(
                height: 10,
              ),
              ProductPrice(
                productEntity: resellEntity,
              ),
              const SizedBox(
                height: 120,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  'Meet The Seller',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(
                height: 8, // Add spacing between the text and ProductUser
              ),
              ProductUser(productEntity: resellEntity)
            ],
          ),
        ),
      ),
    );
  }
}
