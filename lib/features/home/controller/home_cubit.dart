import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/enums/request_status_enums.dart';
import 'package:news_app/features/home/controller/home_state.dart';
import 'package:news_app/features/home/repos/news_repo.dart';

class HomeCubit extends Cubit<HomeState> {
  final BaseNewsRepo newsRepo;

  HomeCubit(this.newsRepo) : super(HomeState.initial()) {
    getEveryThing();
    getTopHeadlines();
  }

  Future<void> getEveryThing() async {
    try {
      final newsEveryThingList = await newsRepo.getEveryThing();
      if (isClosed) return;
      emit(state.copyWith(
        newsEveryThingList: newsEveryThingList,
        everyThingState: RequestStatusEnums.loaded,
      ));
    } catch (e) {
      if (isClosed) return;
      emit(state.copyWith(
        everyThingState: RequestStatusEnums.error,
        everyThingErrorMessage: e.toString(),
      ));
    }
  }

  Future<void> getTopHeadlines({String? category}) async {
    try {
      emit(state.copyWith(topHeadLinesState: RequestStatusEnums.loading));
      final newsTopHeadlinesList = await newsRepo.getTopHeadLines(selectedCategory: category);
      if (isClosed) return;
      emit(state.copyWith(
        newsTopHeadlinesList: newsTopHeadlinesList,
        topHeadLinesState: RequestStatusEnums.loaded,
      ));
    } catch (e) {
      if (isClosed) return;
      emit(state.copyWith(topHeadLinesState: RequestStatusEnums.error));
    }
  }

  void updateSelectedCategory(String category) {
    emit(state.copyWith(selectedCategory: category));
    getTopHeadlines(category: category);
  }
}
