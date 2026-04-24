import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/constants/app_sizes.dart';
import 'package:news_app/core/datasource/local_data/shared_prefs.dart';
import 'package:news_app/features/auth/login_screen.dart';
import 'package:news_app/features/on_boarding/controller/on_boarding_cubit.dart';
import 'package:news_app/features/on_boarding/controller/on_boarding_state.dart';
import 'package:news_app/features/on_boarding/models/on_boarding_model.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  Future<void> _onFinish(BuildContext context) async {
    await PrefsService().setBool('onboarding_complete', true);
    if (context.mounted) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => OnBoardingCubit(),
      child: BlocBuilder<OnBoardingCubit, OnBoardingState>(
        builder: (context, state) {
          final cubit = context.read<OnBoardingCubit>();
          return Scaffold(
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: AppSizes.spaceXXLarge, horizontal: AppSizes.paddingRegular),
                child: Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        controller: cubit.pageController,
                        onPageChanged: (value) => cubit.onPageChange(value),
                        itemCount: OnBoardingModel.onBoardingItems.length,
                        itemBuilder: (context, index) {
                          final OnBoardingModel onBoardingModel = OnBoardingModel.onBoardingItems[index];
                          return Column(
                            children: [
                              Align(
                                alignment: Alignment.bottomRight,
                                child: TextButton(
                                  onPressed: () {
                                    _onFinish(context);
                                  },
                                  child: (state.currentIndex != OnBoardingModel.onBoardingItems.length - 1)
                                      ? Text('Skip', style: TextStyle(fontSize: AppSizes.fs14))
                                      : const SizedBox.shrink(),
                                ),
                              ),
                              Image.asset(onBoardingModel.image),
                              SizedBox(height: AppSizes.spaceXLarge),
                              Text(
                                onBoardingModel.title,
                                style: TextStyle(
                                  color: const Color(0xff4E4B66),
                                  fontSize: AppSizes.fs20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: AppSizes.spaceMedium),
                              Text(
                                textAlign: TextAlign.center,
                                onBoardingModel.description,
                                style: TextStyle(
                                  color: const Color(0xff4E4B66),
                                  fontSize: AppSizes.fs16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    SmoothPageIndicator(
                      controller: cubit.pageController,
                      count: 3,
                      axisDirection: Axis.horizontal,
                      effect: const JumpingDotEffect(activeDotColor: Color(0xffC53030)),
                    ),
                    SizedBox(height: AppSizes.spaceOnBoardingBottom),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (state.currentIndex != OnBoardingModel.onBoardingItems.length - 1) {
                            cubit.pageController.nextPage(
                              duration: const Duration(milliseconds: 200),
                              curve: Curves.bounceInOut,
                            );
                          } else {
                            _onFinish(context);
                          }
                        },
                        child: (state.currentIndex != OnBoardingModel.onBoardingItems.length - 1)
                            ? const Text('Next')
                            : const Text('Get Started'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
