import 'package:news_app/core/enums/request_status_enums.dart';
import 'package:news_app/features/home/models/news_article_model.dart';

class SearchState {
  final List<NewsArticleModel> newsEveryThingList;
  final RequestStatusEnums everyThingState;
  final String everyThingErrorMessage;

  SearchState({
    required this.newsEveryThingList,
    required this.everyThingState,
    required this.everyThingErrorMessage,
  });

  factory SearchState.initial() {
    return SearchState(
      newsEveryThingList: [],
      everyThingState: RequestStatusEnums.loaded,
      everyThingErrorMessage: '',
    );
  }

  SearchState copyWith({
    List<NewsArticleModel>? newsEveryThingList,
    RequestStatusEnums? everyThingState,
    String? everyThingErrorMessage,
  }) {
    return SearchState(
      newsEveryThingList: newsEveryThingList ?? this.newsEveryThingList,
      everyThingState: everyThingState ?? this.everyThingState,
      everyThingErrorMessage: everyThingErrorMessage ?? this.everyThingErrorMessage,
    );
  }
}
