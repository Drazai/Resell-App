import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:testing/common/widgets/button/app_button.dart';

class SigningPage extends StatelessWidget {
  const SigningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _siginText(context),
            SizedBox(
              height: 20,
            ),
            _emailPlaceHolder(context),
            SizedBox(
              height: 20,
            ),
            _continueButton(context),
            SizedBox(
              height: 20,
            ),
            _createNewAcc(context)
          ], //children
        ),
      ),
    );
  }

  Widget _siginText(BuildContext context) {
    return Text(
      'Sign In',
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }

  Widget _emailPlaceHolder(BuildContext context) {
    return TextField(
      decoration: InputDecoration(hintText: 'Enter EMAIL'),
    );
  }

  Widget _continueButton(BuildContext context) {
    return BasicAppButton(onPressed: () {}, title: 'Continue');
  }

  Widget _createNewAcc(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: 'New?'),
          TextSpan(
            text: 'Crete now',
            recognizer: TapGestureRecognizer()..onTap = () {},
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
