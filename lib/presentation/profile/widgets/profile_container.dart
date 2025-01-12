import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/domain/auth/entity/user.dart';
import 'package:testing/presentation/Home/bloc/user_info_display_cubit.dart';
import 'package:testing/presentation/Home/bloc/user_info_display_state.dart';

class ProfileContainer extends StatelessWidget {
  // final UserEntity userEntity;

  const ProfileContainer({
    Key? key,
    // required this.userEntity,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onProfileTap,
          child: Container(
            height: 100,
            width: 100,
            decoration: const BoxDecoration(
              color: Colors.teal,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                Icons.person_rounded,
                size: 34,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Name',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Future<void> onProfileTap() async {
    // Example logic for picking an image (you can customize this)
    print("Profile tapped!");
  }
}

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
//   // setState(() => pickedImage = imageBytes);
// }
class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserInfoDisplayCubit()..displayUserInfo(),
      child: BlocBuilder<UserInfoDisplayCubit, UserInfoDisplayState>(
        builder: (context, state) {
          if (state is UserInfoLoading) {
            return const CircularProgressIndicator();
          }
          if (state is UserInfoLoaded) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 20,
                ),
                _products(state.user)
              ],
            );
          }
          return Container();
        },
      ),
    );
  }

  Widget _products(UserEntity user) {
    return Column(
      children: [
        GestureDetector(
          onTap: onProfileTap,
          child: Container(
            height: 100,
            width: 100,
            decoration: const BoxDecoration(
              color: Colors.teal,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                Icons.person_rounded,
                size: 34,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          user.email,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}

Future<void> onProfileTap() async {
  // Example logic for picking an image (you can customize this)
  print("Profile tapped!");
}
