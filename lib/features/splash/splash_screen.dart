import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/datasource/local_data/shared_prefs.dart';
import 'package:news_app/features/auth/login_screen.dart';
import 'package:news_app/features/main/main_screen.dart';
import 'package:news_app/features/on_boarding/on_boarding_screen.dart';
import 'package:news_app/features/profile/controller/user_cubit.dart';
import 'package:news_app/features/profile/controller/user_state.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterSplash();
  }

  Future<void> _navigateAfterSplash() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    final userCubit = context.read<UserCubit>();

    await userCubit.checkLoginStatus();

    if (!mounted) return;

    final state = userCubit.state;
    final isLoggedIn = state is UserLoaded ? state.isLoggedIn : false;

    if (isLoggedIn) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen()));
    } else {
      final onBoardingCompleted = PrefsService().getBool('onboarding_complete') ?? false;

      if (onBoardingCompleted) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
      } else {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const OnBoardingScreen()));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image.asset('assets/images/splash_screen.png', width: double.infinity, fit: BoxFit.fill),
    );
  }
}
