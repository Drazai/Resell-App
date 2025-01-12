import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/presentation/sell/bloc/categories_display_cubit.dart';
import 'package:testing/presentation/sell/bloc/categories_display_states.dart';
import 'package:testing/presentation/sell/bloc/categories_selection_cubit.dart';

import '../../../core/configs/theme/app_colors.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  static final Map<String, String> categoryDisplayNames = {
    'FakoTCcdQueqcG8JNGz5': 'Accessories',
    '2pWRMFgqEv2I4vJSM5LQ': 'Top Wear',
    'OcSSS2wAA9axPXBXZak6': 'Shoe'
  };
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background, // Bottom sheet background color
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header text
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Select a Category',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: BlocBuilder<CategoriessDisplayCubit, ChooseCatDisplayState>(
              builder: (context, state) {
                if (state is ChooseCatLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is ChooseCatLoaded) {
                  return _categoryList(context, state.category);
                }
                if (state is ChooseCatLoadFailure) {
                  return Center(child: Text(state.message));
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryList(BuildContext context,
      List<QueryDocumentSnapshot<Map<String, dynamic>>> category) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemBuilder: (context, index) {
        final firestoreValue = category[index].data()['value'];
        final displayName = categoryDisplayNames[firestoreValue] ??
            firestoreValue; // Use friendly name if available, otherwise fallback to firestoreValue
        return GestureDetector(
          onTap: () {
            Navigator.pop(context);
            context.read<CategorySelectionCubit>().selectCategory(
                  firestoreValue,
                );
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              displayName, // Display friendly name
              style: const TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
        );
      },
      separatorBuilder: (context, index) => const SizedBox(height: 20),
      itemCount: category.length,
    );
  }
}
