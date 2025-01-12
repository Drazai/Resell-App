import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:testing/common/bloc/button/button_state.dart';
import 'package:testing/common/bloc/button/button_state_cubit.dart';
import 'package:testing/common/helper/bottomsheet/app_bottomsheet.dart';
import 'package:testing/common/widgets/appbar/app_bar.dart';
import 'package:testing/common/widgets/button/basic_reactive_button.dart';
import 'package:testing/core/configs/theme/app_colors.dart';
import 'package:testing/presentation/sell/bloc/categories_display_cubit.dart';
import 'package:testing/presentation/sell/bloc/categories_selection_cubit.dart';
import 'package:testing/presentation/sell/widget/categories.dart';

class ListingPage extends StatefulWidget {
  const ListingPage({super.key});

  @override
  State<ListingPage> createState() => _ListingPageState();
}

class _ListingPageState extends State<ListingPage> {
  final List<File?> _images = [];
  final List<Map<String, String>> uploadedImages = [];

  // Holds the list of images
  final CollectionReference _reference =
      FirebaseFirestore.instance.collection('Resell');

  final TextEditingController _lastNameCon = TextEditingController();

  final TextEditingController _emailCon = TextEditingController();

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
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 40,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _text(context),
                  const SizedBox(
                    height: 20,
                  ),
                  _imageList(context),
                  const SizedBox(
                    height: 20,
                  ),
                  _titlePlaceHolder(context),
                  const SizedBox(
                    height: 20,
                  ),
                  _pricePlaceHolder(context),
                  const SizedBox(
                    height: 20,
                  ),
                  _chooseCategory(context),
                  const SizedBox(
                    height: 20,
                  ),
                  _finishButton(context)
                ], //children
              ),
            ),
          ),
        ));
  }

  Widget _text(BuildContext context) {
    return const Text(
      'Item Details',
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }

  Widget _imageList(BuildContext context) {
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

  Widget _titlePlaceHolder(BuildContext context) {
    return TextField(
      controller: _lastNameCon,
      decoration: const InputDecoration(hintText: 'Name your item'),
    );
  }

  Widget _pricePlaceHolder(BuildContext context) {
    return TextField(
      controller: _emailCon,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(hintText: 'Enter price'),
    );
  }

  Widget _chooseCategory(BuildContext context) {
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

  Widget _finishButton(BuildContext context) {
    return Container(
      height: 100,
      color: AppColors.background,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: Builder(builder: (context) {
          return BasicReactiveButton(
            onPressed: () async {
              try {
                final List<String> uploadedImageUrls = [];

                // Upload each image and store the URL in the list
                for (final image in _images) {
                  if (image != null) {
                    final uploadResult = await _uploadImage(image);
                    if (uploadResult != null) {
                      uploadedImageUrls.add(uploadResult);
                    }
                  }
                }

                // Validate inputs
                final String name = _lastNameCon.text.trim();
                final num price = num.tryParse(_emailCon.text.trim()) ?? 0;
                final String category =
                    context.read<CategorySelectionCubit>().selectedCategory;
                var currentUser = FirebaseAuth.instance.currentUser;

                if (name.isNotEmpty &&
                    price > 0 &&
                    category.isNotEmpty &&
                    uploadedImageUrls.isNotEmpty) {
                  // Save data to Firestore
                  final docRef = await _reference.add({
                    'title': name,
                    'price': price,
                    'images': uploadedImageUrls, // Save URLs as an array
                    'categoryId': category,
                    'createdDate': FieldValue.serverTimestamp(),
                    'seller': currentUser?.uid
                  });
                  await docRef.update({'productId': docRef.id});

                  // Reset state
                  setState(() {
                    _images.clear();
                    _lastNameCon.clear();
                    _emailCon.clear();
                  });

                  context.read<CategorySelectionCubit>().emit('');
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Data submitted successfully!')),
                  );
                } else {
                  throw Exception(
                      'Please fill out all fields and upload images.');
                }
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Error: ${e.toString()}')),
                );
              }
            },
            title: 'Finish',
          );
        }),
      ),
    );
  }
}

Future<String?> _uploadImage(File image) async {
  try {
    final uniqueName =
        '${DateTime.now().millisecondsSinceEpoch}.jpg'; // Unique file name
    final storageRef =
        FirebaseStorage.instance.ref().child('images_Resell/$uniqueName');
    await storageRef.putFile(image);
    // Retrieve the download URL of the uploaded image
    final imageUrl = await storageRef.getDownloadURL();
    return imageUrl; // Return the image URL as a string
  } catch (e) {
    print('Error uploading image: $e');
    return null;
  }
}
