import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/enums/request_status_enums.dart';
import 'package:news_app/features/home/repos/news_repo.dart';
import 'package:news_app/features/search/controller/search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final BaseNewsRepo newsRepo;
  final TextEditingController searchController = TextEditingController();

  SearchCubit(this.newsRepo) : super(SearchState.initial());

  Future<void> getEveryThing() async {
    try {
      emit(state.copyWith(everyThingState: RequestStatusEnums.loading));
      final newsEveryThingList = await newsRepo.getEveryThing(query: searchController.text);
      if (isClosed) return;
      emit(state.copyWith(newsEveryThingList: newsEveryThingList, everyThingState: RequestStatusEnums.loaded));
    } catch (e) {
      if (isClosed) return;
      emit(state.copyWith(everyThingState: RequestStatusEnums.error, everyThingErrorMessage: e.toString()));
    }
  }

  @override
  Future<void> close() {
    searchController.dispose();
    return super.close();
  }
}
