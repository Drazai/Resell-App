import 'package:flutter/material.dart';
import 'package:testing/presentation/profile/widgets/sign_out_tile.dart';

import '../widgets/my_favorties_tile.dart';
import '../widgets/profile_container.dart';

class ProfilePage extends StatelessWidget {
  // final UserEntity userEntity;

  const ProfilePage({
    Key? key,
    // required this.userEntity,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 1.0, right: 300),
              child: Text(
                'Profile',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 16),
            Center(
              child: Padding(
                padding: EdgeInsets.only(bottom: 30.0),
                child: Test(),
              ),
            ),
            MyFavortiesTile(),
            SizedBox(height: 15),
            SignOutTile()
          ],
        ),
      ),
    );
  }
}
