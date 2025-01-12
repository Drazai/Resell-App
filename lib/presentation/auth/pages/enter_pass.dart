//
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/common/bloc/button/button_state.dart';
import 'package:testing/common/bloc/button/button_state_cubit.dart';
import 'package:testing/common/helper/navigator/app_navigator.dart';
import 'package:testing/common/widgets/appbar/app_bar.dart';
import 'package:testing/common/widgets/button/basic_reactive_button.dart';
//
import 'package:testing/data/auth/models/user_signin_req.dart';
import 'package:testing/domain/auth/usecases/signin.dart';
import 'package:testing/presentation/Home/pages/home.dart';
import 'package:testing/presentation/auth/pages/forgot_password.dart';

class EnterPass extends StatelessWidget {
  final UserSigninReq signinReq;
  EnterPass({required this.signinReq, super.key});

  final TextEditingController _passwordCon = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BasicAppbar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
        child: BlocProvider(
          create: (context) => ButtonStateCubit(),
          child: BlocListener<ButtonStateCubit, ButtonState>(
            listener: (context, state) {
              if (state is ButtonFailureState) {
                var snackbar = SnackBar(
                  content: Text(state.errorMessage),
                  behavior: SnackBarBehavior.floating,
                );
                ScaffoldMessenger.of(context).showSnackBar(snackbar);
              }

              if (state is ButtonSuccessState) {
                AppNavigator.pushAndRemove(
                    context, const HomePage()); //HomePage()
              }
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _siginText(context),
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
                _forgotPassword(context)
              ], //children
            ),
          ),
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

  Widget _passwordPlaceHolder(BuildContext context) {
    return TextField(
      controller: _passwordCon,
      decoration: const InputDecoration(hintText: 'Enter Password'),
    );
  }

  Widget _continueButton(BuildContext context) {
    return Builder(
      //build new context
      builder: (context) {
        return BasicReactiveButton(
            onPressed: () {
              signinReq.password = _passwordCon.text;
              context
                  .read<ButtonStateCubit>()
                  .execute(usecase: SigninUseCase(), params: signinReq);
            },
            title: 'Continue');
      },
    );
  }

  Widget _forgotPassword(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          const TextSpan(text: 'Forgor?  '),
          TextSpan(
            text: 'Reset',
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                AppNavigator.push(context, ForgotPasswordPage());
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
