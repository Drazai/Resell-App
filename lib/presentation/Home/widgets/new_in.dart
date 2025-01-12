// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:testing/common/bloc/products/products_display_state.dart';
// import 'package:testing/domain/product/entity/product_entity.dart';
// import 'package:testing/domain/product/usecases/get_new_product_in.dart';
//
// import '../../../common/bloc/products/products_display_cubit.dart';
// import '../../../common/widgets/product/product_card.dart';
// import '../../../service_locator.dart';
//
// class NewIn extends StatelessWidget {
//   const NewIn({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) =>
//           ProductsDisplayCubit(useCase: sl<GetNewProductInUseCase>())
//             ..displayProducts(),
//       child: BlocBuilder<ProductsDisplayCubit, ProductsDisplayState>(
//         builder: (context, state) {
//           if (state is ProductLoading) {
//             return const CircularProgressIndicator();
//           }
//           if (state is ProductLoaded) {
//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 _newIn(),
//                 const SizedBox(
//                   height: 20,
//                 ),
//                 _products(state.products)
//               ],
//             );
//           }
//           return Container();
//         },
//       ),
//     );
//   }
//
//   Widget _newIn() {
//     return const Padding(
//       padding: EdgeInsets.symmetric(horizontal: 16),
//       child: Text(
//         'Just Uploaded ',
//         style: TextStyle(
//             fontWeight: FontWeight.bold, fontSize: 19, color: Colors.white),
//       ),
//     );
//   }
// }
//
// Widget _products(List<ProductEntity> products) {
//   return SizedBox(
//     height: 340,
//     child: ListView.separated(
//       shrinkWrap: true,
//       padding: const EdgeInsets.symmetric(
//         horizontal: 16,
//       ),
//       scrollDirection: Axis.horizontal,
//       itemBuilder: (context, index) {
//         return ProductCard(productEntity: products[index]);
//       },
//       separatorBuilder: (context, index) => const SizedBox(
//         width: 10,
//       ),
//       itemCount: products.length,
//     ),
//   );
// }
