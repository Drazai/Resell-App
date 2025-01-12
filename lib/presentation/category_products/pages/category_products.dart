import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/common/bloc/products/product_display_cubit.dart';
import 'package:testing/common/bloc/products/product_display_state.dart';
import 'package:testing/common/widgets/appbar/app_bar.dart';
import 'package:testing/common/widgets/product/resell_card.dart';
import 'package:testing/domain/category/entity/category.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';
import 'package:testing/domain/product%20resell/usecases/get_resell_bycategoryid.dart';

import '../../../service_locator.dart';

class CategoryProductsPage extends StatelessWidget {
  final CategoryEntity categoryEntity;

  const CategoryProductsPage({required this.categoryEntity, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BasicAppbar(),
      body: BlocProvider(
        create: (context) => ProductDisplayCubit(
          useCase: sl<GetProductsResellByCategoryIdUseCase>(),
        )..displayProducts(params: categoryEntity.categoryId),
        child: BlocBuilder<ProductDisplayCubit, ProductResellDisplayState>(
            builder: (context, state) {
          if (state is ProductsLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is ProductsLoaded) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _categoryInfo(state.product),
                  const SizedBox(
                    height: 10,
                  ),
                  _products(state.product)
                ],
              ),
            );
          }
          return Container();
        }),
      ),
    );
  }

  Widget _categoryInfo(List<ResellEntity> products) {
    return Text(
      '${categoryEntity.title} (${products.length})',
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    );
  }

  Widget _products(List<ResellEntity> products) {
    return Expanded(
      child: GridView.builder(
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.6),
        itemBuilder: (BuildContext context, int index) {
          return ResellCard(resellEntity: products[index]);
        },
      ),
    );
  }
}
