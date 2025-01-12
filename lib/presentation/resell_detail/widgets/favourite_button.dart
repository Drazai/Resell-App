import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';
import 'package:testing/presentation/resell_detail/bloc/favourite_icon_cubit.dart';

import '../../../core/configs/theme/app_colors.dart';

class FavouriteButton extends StatelessWidget {
  final ResellEntity productEntity;
  const FavouriteButton({required this.productEntity, super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        context.read<FavouriteIconCubit>().onTap(productEntity);
      },
      icon: Container(
        height: 40,
        width: 40,
        decoration: const BoxDecoration(
            color: AppColors.secondBackground, shape: BoxShape.circle),
        child: BlocBuilder<FavouriteIconCubit, bool>(
          builder: (context, state) => Icon(
              state ? Icons.favorite : Icons.favorite_outline,
              size: 15,
              color: Colors.white),
        ),
      ),
    );
  }
}
