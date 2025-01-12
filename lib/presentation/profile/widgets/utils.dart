// // import 'dart:typed_data'; // Import dart:typed_data
// //
// // import 'package:image_picker/image_picker.dart';
// //
// // Future<Uint8List?> pickImage(ImageSource source) async {
// //   final ImagePicker _imagePicker = ImagePicker();
// //   XFile? _file = await _imagePicker.pickImage(source: source);
// //   if (_file != null) {
// //     return await _file.readAsBytes();
// //   }
// //   print('No image selected');
// //   return null; // Return null when no image is selected
// // }

// // import 'package:image_picker/image_picker.dart';
// //
// // Future<void> onProfileTap() async {
// //   final ImagePicker picker = ImagePicker();
// //   final XFile? image = await picker.pickImage(source: ImageSource.gallery);
// //   if (image == null) return;
// // }

// import 'dart:typed_data';
//
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:image_picker/image_picker.dart';
//
// Future<void> onProfileTap() async {
//   final ImagePicker picker = ImagePicker();
//   final XFile? image = await picker.pickImage(source: ImageSource.gallery);
//   if (image == null) return;
//
//   final storageRef = FirebaseStorage.instance.ref();
//   final imageRef = storageRef.child("profile_1");
//   final imageBytes = await image.readAsBytes();
//   await imageRef.putData(imageBytes);
//
//   Uint8List pickedImage;
//   setState(() => pickedImage = imageBytes);
// }
//
// void setState(Uint8List Function() param0) {}
