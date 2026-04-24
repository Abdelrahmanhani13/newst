import 'dart:convert';
import 'package:news_app/core/models/user_model.dart';
import 'package:news_app/features/home/models/news_article_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsService {
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';

  static final PrefsService _instance = PrefsService._internal();

  // singleton instance
  factory PrefsService() {
    return _instance;
  }
  PrefsService._internal();

  late final SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  String? getString(String key) {
    return _prefs.getString(key);
  }

  Future<bool> setString(String key, String value) async {
    return await _prefs.setString(key, value);
  }

  Future<bool> setBool(String key, bool value) async {
    return await _prefs.setBool(key, value);
  }

  bool? getBool(String key) {
    return _prefs.getBool(key);
  }

  Future<bool> remove(String key) {
    return _prefs.remove(key);
  }

  Future<bool> clear() async {
    return await _prefs.clear();
  }

  // Token management
  String? getAccessToken() => getString(_accessTokenKey);
  Future<bool> setAccessToken(String value) => setString(_accessTokenKey, value);

  String? getRefreshToken() => getString(_refreshTokenKey);
  Future<bool> setRefreshToken(String value) => setString(_refreshTokenKey, value);

  Future<void> clearTokens() async {
    await remove(_accessTokenKey);
    await remove(_refreshTokenKey);
  }

  // User management
  static const String _userKey = 'user_data';

  UserModel? getUser() {
    final userStr = getString(_userKey);
    if (userStr != null) {
      try {
        return UserModel.fromJson(jsonDecode(userStr));
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  Future<bool> saveUser(UserModel user) async {
    return await setString(_userKey, jsonEncode(user.toJson()));
  }

  Future<bool> deleteUser() async {
    return await remove(_userKey);
  }

  // Bookmark management
  static const String _bookmarksKey = 'bookmarks_data';

  List<NewsArticleModel> getAllBookmarks() {
    final bookmarksStr = getString(_bookmarksKey);
    if (bookmarksStr != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(bookmarksStr);
        return jsonList.map((e) => NewsArticleModel.fromJson(e)).toList();
      } catch (e) {
        return [];
      }
    }
    return [];
  }

  Future<bool> saveBookmark(NewsArticleModel news) async {
    final bookmarks = getAllBookmarks();
    if (!bookmarks.any((e) => e.url == news.url)) {
      bookmarks.add(news);
      return await setString(_bookmarksKey, jsonEncode(bookmarks.map((e) => e.toJson()).toList()));
    }
    return false;
  }

  Future<bool> removeBookmark(String url) async {
    final bookmarks = getAllBookmarks();
    bookmarks.removeWhere((e) => e.url == url);
    return await setString(_bookmarksKey, jsonEncode(bookmarks.map((e) => e.toJson()).toList()));
  }
}
