import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:testing/common/helper/navigator/app_navigator.dart';
import 'package:testing/common/widgets/appbar/app_bar.dart';
import 'package:testing/common/widgets/button/app_button.dart';
import 'package:testing/data/auth/models/user_signin_req.dart';
import 'package:testing/presentation/auth/pages/enter_pass.dart';
import 'package:testing/presentation/auth/pages/signup.dart';

class SigningPage extends StatelessWidget {
  SigningPage({super.key});
  final TextEditingController _emailCon = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BasicAppbar(
        hideBack: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _siginText(context),
            const SizedBox(
              height: 20,
            ),
            _emailPlaceHolder(context),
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
      'Sign In',
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }

  Widget _emailPlaceHolder(BuildContext context) {
    return TextField(
      controller: _emailCon,
      decoration: const InputDecoration(hintText: 'Enter Email'),
    );
  }

  Widget _continueButton(BuildContext context) {
    return BasicAppButton(
        onPressed: () {
          AppNavigator.push(
            context,
            EnterPass(
              signinReq: UserSigninReq(
                email: _emailCon.text, //email controller
              ),
            ),
          );
        },
        title: 'Continue');
  }

  Widget _createNewAcc(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          const TextSpan(text: "Don't have an account yet?  "),
          TextSpan(
            text: 'Create now',
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                AppNavigator.push(context, SignupPage());
              },
            style: const TextStyle(
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
