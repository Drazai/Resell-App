import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:testing/common/bloc/button/button_state.dart';
import 'package:testing/common/bloc/button/button_state_cubit.dart';
import 'package:testing/common/helper/bottomsheet/app_bottomsheet.dart';
import 'package:testing/common/helper/navigator/app_navigator.dart';
import 'package:testing/common/widgets/appbar/app_bar.dart';
import 'package:testing/core/configs/theme/app_colors.dart';
import 'package:testing/presentation/sell/bloc/categories_display_cubit.dart';
import 'package:testing/presentation/sell/bloc/categories_selection_cubit.dart';
import 'package:testing/presentation/sell/pages/listing_page.dart';
import 'package:testing/presentation/sell/widget/categories.dart';

class SellPage extends StatefulWidget {
  const SellPage({super.key});

  @override
  State<SellPage> createState() => _SellPageState();
}

class _SellPageState extends State<SellPage> {
  String imageUrl = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 60),
        const Padding(
          padding: EdgeInsets.only(left: 30.0),
          child: Text(
            'List your item',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () async {
            AppNavigator.push(context, const ListingPage());
            // ImagePicker picker = ImagePicker();
            // XFile? file = await picker.pickImage(source: ImageSource.camera);
            // print('${file?.path}');
            // if (file == null) return;
            // String uniqueFileName =
            //     DateTime.now().millisecondsSinceEpoch.toString();
            //
            // Reference referenceRoot = FirebaseStorage.instance.ref();
            // Reference referenceImage = referenceRoot.child('image_resell');
            // Reference referenceImageToUpload =
            //     referenceImage.child(uniqueFileName);
            // try {
            //   await referenceImageToUpload.putFile(File(file!.path));
            //   imageUrl = await referenceImageToUpload.getDownloadURL();
            // } catch (error) {}
          },
          child: Center(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8.0),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 95, vertical: 16),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.camera_alt),
                  SizedBox(height: 8),
                  Text(
                    'Add a Photo to start listing',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class TargetPage extends StatefulWidget {
  const TargetPage({super.key});

  @override
  State<TargetPage> createState() => _TargetPageState();
}

class _TargetPageState extends State<TargetPage> {
  final List<File?> _images = []; // Holds the list of images
  final CollectionReference _reference =
      FirebaseFirestore.instance.collection('Resell');
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Start with one container
    _images.add(null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BasicAppbar(),
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => CategorySelectionCubit()),
          BlocProvider(create: (context) => CategoriessDisplayCubit()),
          BlocProvider(create: (context) => ButtonStateCubit())
        ],
        child: BlocListener<ButtonStateCubit, ButtonState>(
          listener: (context, state) {
            if (state is ButtonFailureState) {
              var snackbar = SnackBar(
                content: Text(state.errorMessage),
                behavior: SnackBarBehavior.floating,
              );
              ScaffoldMessenger.of(context).showSnackBar(snackbar);
            }
          },
          child: Center(
            child: Column(
              children: [
                _title(),
                const SizedBox(height: 20),
                _imageListView(),
                const SizedBox(height: 24),
                _chooseCat(),
                const SizedBox(height: 20),
                _category(),
                ElevatedButton(
                  onPressed: () async {
                    await _submit();
                  },
                  child: const Text('Submit All'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _title() {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Text(
        'Tap a container to take or retake a photo. Maximum 9 images allowed.',
        style: TextStyle(fontSize: 16),
      ),
    );
  }

  Widget _imageListView() {
    return SizedBox(
      height: 150, // Fixed height for horizontal scroll
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _images.length < 9 ? _images.length + 1 : 9,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          if (index == _images.length && _images.length < 9) {
            // add new Container
            return GestureDetector(
              onTap: () async {
                final picture =
                    await ImagePicker().pickImage(source: ImageSource.camera);
                if (picture != null) {
                  final newImage = File(picture.path);
                  setState(() {
                    _images.add(newImage); // Add new image to the list
                  });
                }
              },
              child: Container(
                width: 150,
                height: 150,
                color: Colors.grey,
                child: const Center(
                  child: Icon(
                    Icons.add,
                    color: Colors.white,
                    size: 50,
                  ),
                ),
              ),
            );
          }

          // Display Existing Images
          return GestureDetector(
            onTap: () async {
              final picture =
                  await ImagePicker().pickImage(source: ImageSource.camera);
              if (picture != null) {
                final newImage = File(picture.path);
                setState(() {
                  _images[index] = newImage; // Update specific container
                });
              }
            },
            child: Container(
              width: 150,
              height: 150,
              color: Colors.grey,
              child: _images[index] != null
                  ? ClipRRect(
                      child: Image.file(
                        _images[index]!,
                        fit: BoxFit.cover,
                      ),
                    )
                  : const Center(
                      child: Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 50,
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }

  Widget _chooseCat() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextFormField(
            controller: _controller1,
            decoration: const InputDecoration(
              labelText: 'Text Field 1',
            ),
          ),
          const SizedBox(height: 16.0),
          TextFormField(
            controller: _controller2,
            decoration: const InputDecoration(
              labelText: 'Text Field 2',
            ),
          ),
        ],
      ),
    );
  }

  Widget _category() {
    return BlocBuilder<CategorySelectionCubit, String>(
        builder: (context, state) {
      return GestureDetector(
        onTap: () {
          AppBottomsheet.display(
              context,
              MultiBlocProvider(providers: [
                BlocProvider.value(
                  value: context.read<CategorySelectionCubit>(),
                ),
                BlocProvider.value(
                    value: context.read<CategoriessDisplayCubit>()
                      ..displayCategories())
              ], child: const Categories()));
        },
        child: Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
              color: AppColors.secondBackground,
              borderRadius: BorderRadius.circular(30)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text(state), const Icon(Icons.keyboard_arrow_down)],
          ),
        ),
      );
    });
  }

  Future<void> _submit() async {
    try {
      final List<Map<String, String>> uploadedImages = [];

      for (final image in _images) {
        if (image != null) {
          final uploadResult = await _uploadImage(image);
          if (uploadResult != null) {
            uploadedImages.add(uploadResult);
          }
        }
      }

      final String title = _controller1.text.trim();
      final String description = _controller2.text.trim();
      final String category =
          context.read<CategorySelectionCubit>().selectedCategory;

      if (title.isNotEmpty || description.isNotEmpty || category.isNotEmpty) {
        await _reference.add({
          'title': title,
          'description': description,
          'images': uploadedImages,
          'category': category,
        });

        // Reset state
        setState(() {
          _images.clear();
          _images.add(null);
          _controller1.clear();
          _controller2.clear();
        });

        context.read<CategorySelectionCubit>().emit('');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data submitted successfully!')),
        );
      } else {
        throw Exception('Please fill out all fields.');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  Future<Map<String, String>?> _uploadImage(File image) async {
    try {
      final uniqueName =
          '${DateTime.now().millisecondsSinceEpoch}.jpg'; // Unique file name
      final storageRef =
          FirebaseStorage.instance.ref().child('images_Resell/$uniqueName');
      await storageRef.putFile(image);
      final imageUrl = await storageRef.getDownloadURL();
      return {
        'imageUrl': imageUrl,
        'imageName': uniqueName,
      };
    } catch (e) {
      print('Error uploading image: $e');
      return null;
    }
  }
}
// Widget _categories(List<CategoryEntity> categories) {
//   return BlocBuilder<CategoriesDisplayCubit, CategoriesDisplayState>(
//     builder: (context, state) {
//       if (state is CategoriesLoading) {
//         return const Center(child: CircularProgressIndicator());
//       }
//       if (state is CategoriesLoaded) {
//         return ListView.separated(
//             shrinkWrap: true,
//             itemBuilder: (context, index) {
//               return Container(
//                 height: 70,
//                 padding: const EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                     color: AppColors.secondBackground,
//                     borderRadius: BorderRadius.circular(0)),
//                 child: Row(
//                   children: [
//                     Container(
//                       height: 50,
//                       width: 50,
//                       decoration: BoxDecoration(
//                           color: Colors.white,
//                           shape: BoxShape.circle,
//                           image: DecorationImage(
//                               image: NetworkImage(
//                                   ImageDisplayHelper.generateCategoryImageURL(
//                                       state.categories[index].image)))),
//                     ),
//                     const SizedBox(width: 15),
//                     Text(
//                       state.categories[index].title,
//                       style: const TextStyle(
//                           fontSize: 16, fontWeight: FontWeight.w400),
//                     )
//                   ],
//                 ),
//               );
//             },
//             separatorBuilder: (context, index) => const SizedBox(
//                   height: 10,
//                 ),
//             itemCount: state.categories.length);
//       }
//       return Container();
//     },
//   );
// }
