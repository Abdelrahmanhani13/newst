import 'package:news_app/features/home/models/news_article_model.dart';

abstract class BookmarkState {}

class BookmarkInitial extends BookmarkState {}

class BookmarkLoaded extends BookmarkState {
  final List<NewsArticleModel> bookmarks;
  BookmarkLoaded(this.bookmarks);
}
