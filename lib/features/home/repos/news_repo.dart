import 'package:news_app/core/datasource/remote_data/api_config.dart';
import 'package:news_app/core/datasource/remote_data/api_service.dart';
import 'package:news_app/features/home/models/news_article_model.dart';

abstract class BaseNewsRepo {
  Future<List<NewsArticleModel>> getTopHeadLines({String? selectedCategory = 'general'});
  Future<List<NewsArticleModel>> getEveryThing({String? query = 'bitcoin'});
}

class NewsRepo extends BaseNewsRepo {
  final ApiService apiService;

  NewsRepo(this.apiService);
  @override
  Future<List<NewsArticleModel>> getTopHeadLines({String? selectedCategory = 'general'}) async {
    Map<String, dynamic> result = await apiService.get(
      ApiConfig.topHeadLines,
      params: {'country': 'us', 'category': selectedCategory},
    );

    return (result['articles'] as List).map((e) => NewsArticleModel.fromJson(e)).toList();
  }

  @override
  Future<List<NewsArticleModel>> getEveryThing({String? query = 'bitcoin'}) async {
    Map<String, dynamic> result = await apiService.get(ApiConfig.everyThing, params: {'q': query});
    //? in this step we convert each new to object and we use it in ui like this news =>controller.newsEveryThingList[index].urlToImage
    return (result['articles'] as List).map((e) => NewsArticleModel.fromJson(e)).toList();
  }
}
