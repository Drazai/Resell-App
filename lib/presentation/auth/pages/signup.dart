import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:testing/common/helper/navigator/app_navigator.dart';
import 'package:testing/common/widgets/appbar/app_bar.dart';
import 'package:testing/common/widgets/button/app_button.dart';
import 'package:testing/presentation/auth/pages/gender_and_age.dart';
import 'package:testing/presentation/auth/pages/signing.dart';

import '../../../data/auth/models/user_request.dart';

class SignupPage extends StatelessWidget {
  SignupPage({super.key});

  final TextEditingController _firstNameCon = TextEditingController();
  final TextEditingController _lastNameCon = TextEditingController();
  final TextEditingController _emailCon = TextEditingController();
  final TextEditingController _passwordCon = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BasicAppbar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 40,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _siginText(context),
            const SizedBox(
              height: 20,
            ),
            _firstNamePlaceHolder(context),
            const SizedBox(
              height: 20,
            ),
            _lastNamePlaceHolder(context),
            const SizedBox(
              height: 20,
            ),
            _emailPlaceHolder(context),
            const SizedBox(
              height: 20,
            ),
            _passwordPlaceHolder(context),
            const SizedBox(
              height: 20,
            ),
            _continueButton(context),
            const SizedBox(
              height: 20,
            ),
            _createNewAcc(context)
          ], //children
        ),
      ),
    );
  }

  Widget _siginText(BuildContext context) {
    return const Text(
      'Create Acc',
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }

  Widget _firstNamePlaceHolder(BuildContext context) {
    return TextField(
      controller: _firstNameCon,
      decoration: const InputDecoration(hintText: 'First Name'),
    );
  }

  Widget _lastNamePlaceHolder(BuildContext context) {
    return TextField(
      controller: _lastNameCon,
      decoration: const InputDecoration(hintText: 'Last Name'),
    );
  }

  Widget _emailPlaceHolder(BuildContext context) {
    return TextField(
      controller: _emailCon,
      decoration: const InputDecoration(hintText: 'Enter Email'),
    );
  }

  Widget _passwordPlaceHolder(BuildContext context) {
    return TextField(
      controller: _passwordCon,
      decoration: const InputDecoration(hintText: 'Enter password'),
    );
  }

  Widget _continueButton(BuildContext context) {
    return BasicAppButton(
        onPressed: () {
          AppNavigator.push(
              context,
              GenderAndAgeSelectionPage(
                userCreationReq: UserCreationReq(
                  firstName: _firstNameCon.text,
                  email: _emailCon.text,
                  lastName: _lastNameCon.text,
                  password: _passwordCon.text,
                ),
              ));
        },
        title: 'Continue');
  }

  Widget _createNewAcc(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          const TextSpan(text: 'Not First Time?  '),
          TextSpan(
            text: 'Sign in',
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                AppNavigator.pushReplacement(context, SigningPage());
              },
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
