import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/on_boarding/controller/on_boarding_state.dart';

class OnBoardingCubit extends Cubit<OnBoardingState> {
  final PageController pageController = PageController();

  OnBoardingCubit() : super(OnBoardingState(0));

  void onPageChange(int value) {
    emit(OnBoardingState(value));
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}
