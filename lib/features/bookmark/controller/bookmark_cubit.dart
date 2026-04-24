import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/datasource/local_data/shared_prefs.dart';
import 'package:news_app/features/bookmark/controller/bookmark_state.dart';
import 'package:news_app/features/home/models/news_article_model.dart';

class BookmarkCubit extends Cubit<BookmarkState> {
  BookmarkCubit() : super(BookmarkInitial());

  void loadBookmarks() {
    final bookmarks = PrefsService().getAllBookmarks();
    emit(BookmarkLoaded(bookmarks));
  }

  bool isBookmarked(NewsArticleModel news) {
    if (state is BookmarkLoaded) {
      return (state as BookmarkLoaded).bookmarks.any((element) => element.url == news.url);
    }
    return false;
  }

  Future<void> toggleBookmark(NewsArticleModel news) async {
    if (state is BookmarkLoaded) {
      final currentBookmarks = List<NewsArticleModel>.from((state as BookmarkLoaded).bookmarks);
      if (isBookmarked(news)) {
        await PrefsService().removeBookmark(news.url);
        currentBookmarks.removeWhere((element) => element.url == news.url);
      } else {
        await PrefsService().saveBookmark(news);
        currentBookmarks.add(news);
      }
      emit(BookmarkLoaded(currentBookmarks));
    }
  }
}
