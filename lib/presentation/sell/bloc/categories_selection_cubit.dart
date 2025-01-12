import 'package:flutter_bloc/flutter_bloc.dart';

class CategorySelectionCubit extends Cubit<String> {
  CategorySelectionCubit() : super('Choose Category');

  String selectedCategory = '';

  final Map<String, String> categoryDisplayNames = {
    'FakoTCcdQueqcG8JNGz5': 'Accessories',
    '2pWRMFgqEv2I4vJSM5LQ': 'Top Wear',
    'OcSSS2wAA9axPXBXZak6': 'Shoe'
  };

  void selectCategory(String category) {
    selectedCategory = category;
    final displayName =
        categoryDisplayNames[category] ?? category; // Get friendly name
    emit(displayName);
  }
}
