import 'package:news_app/core/enums/request_status_enums.dart';
import 'package:news_app/features/home/models/news_article_model.dart';

class HomeState {
  final List<NewsArticleModel> newsEveryThingList;
  final List<NewsArticleModel> newsTopHeadlinesList;
  final String? selectedCategory;
  final RequestStatusEnums everyThingState;
  final String everyThingErrorMessage;
  final RequestStatusEnums topHeadLinesState;

  HomeState({
    required this.newsEveryThingList,
    required this.newsTopHeadlinesList,
    this.selectedCategory,
    required this.everyThingState,
    required this.everyThingErrorMessage,
    required this.topHeadLinesState,
  });

  factory HomeState.initial() {
    return HomeState(
      newsEveryThingList: [],
      newsTopHeadlinesList: [],
      everyThingState: RequestStatusEnums.loading,
      everyThingErrorMessage: '',
      topHeadLinesState: RequestStatusEnums.loading,
    );
  }

  HomeState copyWith({
    List<NewsArticleModel>? newsEveryThingList,
    List<NewsArticleModel>? newsTopHeadlinesList,
    String? selectedCategory,
    RequestStatusEnums? everyThingState,
    String? everyThingErrorMessage,
    RequestStatusEnums? topHeadLinesState,
  }) {
    return HomeState(
      newsEveryThingList: newsEveryThingList ?? this.newsEveryThingList,
      newsTopHeadlinesList: newsTopHeadlinesList ?? this.newsTopHeadlinesList,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      everyThingState: everyThingState ?? this.everyThingState,
      everyThingErrorMessage: everyThingErrorMessage ?? this.everyThingErrorMessage,
      topHeadLinesState: topHeadLinesState ?? this.topHeadLinesState,
    );
  }
}
