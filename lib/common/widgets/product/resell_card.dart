import 'package:flutter/material.dart';
import 'package:testing/common/helper/navigator/app_navigator.dart';
import 'package:testing/core/configs/theme/app_colors.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';
import 'package:testing/presentation/resell_detail/pages/resell_detail.dart';

class ResellCard extends StatelessWidget {
  final ResellEntity resellEntity;

  const ResellCard({required this.resellEntity, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppNavigator.push(
            context,
            ResellDetailPage(
              resellEntity: resellEntity,
            ));
      },
      child: Container(
        width: 200,
        decoration: BoxDecoration(
            color: AppColors.secondBackground,
            borderRadius: BorderRadius.circular(8)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 3,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  image: DecorationImage(
                    fit: BoxFit.fill,
                    image: NetworkImage(
                      // ImageDisplayHelper.generateResellProductImageURL(
                      resellEntity.images[0],
                    ),
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      resellEntity.title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w400),
                    ),
                    const SizedBox(
                      height: 2,
                    ),
                    Row(
                      children: [
                        Text(
                          "RM ${resellEntity.price}",
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
    // );
  }
}
