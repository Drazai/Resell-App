import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:testing/common/helper/navigator/app_navigator.dart';
import 'package:testing/core/configs/assets/app_vectors.dart';
import 'package:testing/core/configs/theme/app_colors.dart';
import 'package:testing/presentation/Home/pages/home.dart';
import 'package:testing/presentation/auth/pages/signing.dart';
import 'package:testing/presentation/splash/bloc/splash_cubit.dart';
import 'package:testing/presentation/splash/bloc/splash_state.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        if (state is UnAuthenticated) {
          AppNavigator.pushReplacement(context, SigningPage());
        }
        if (state is Authenticated) {
          AppNavigator.pushReplacement(context, const HomePage());
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: Center(
          child: SvgPicture.asset(Vectors.appLogo),
        ),
      ),
    );
  }
}
