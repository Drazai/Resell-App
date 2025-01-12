import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/common/widgets/product/resell_card.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';
import 'package:testing/domain/product%20resell/usecases/get_product_resell.dart';
import 'package:testing/presentation/Home/bloc/resell_display_cubit.dart';
import 'package:testing/presentation/Home/bloc/resell_display_state.dart';
import 'package:testing/service_locator.dart';

class ResellProduct extends StatelessWidget {
  const ResellProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ResellDisplayCubit(useCase: sl<GetProductResellUseCase>())
            ..displayProducts(),
      child: BlocBuilder<ResellDisplayCubit, ResellDisplayState>(
        builder: (context, state) {
          if (state is ResellLoading) {
            return const CircularProgressIndicator();
          }
          if (state is ResellLoaded) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _newIn(),
                const SizedBox(
                  height: 20,
                ),
                _products(state.resell)
              ],
            );
          }
          return Container();
        },
      ),
    );
  }

  Widget _newIn() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        'Just Uploaded ',
        style: TextStyle(
            fontWeight: FontWeight.bold, fontSize: 19, color: Colors.white),
      ),
    );
  }
}

Widget _products(List<ResellEntity> resell) {
  return SizedBox(
    height: 340,
    child: ListView.separated(
      reverse: true,
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        return ResellCard(resellEntity: resell[index]);
      },
      separatorBuilder: (context, index) => const SizedBox(
        width: 10,
      ),
      itemCount: resell.length,
    ),
  );
}
