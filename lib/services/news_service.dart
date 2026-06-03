import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class NewsService {
  final Dio dio;
  NewsService(this.dio);
  Future<List<ArticleModel>> getTopHeadlines({required String category}) async {
    return await Future.delayed(const Duration(seconds: 3), () async {
      try {
        var response = await dio.get(
            'https://newsapi.org/v2/top-headlines?country=us&apiKey=b8b9a90e1bee48349ac5becb160c118f&country=eg&category=$category');

        Map<String, dynamic> jsonData = response.data;
        List<dynamic> articles = jsonData['articles'];
        List<ArticleModel> articleslist = [];
        for (var article in articles) {
          ArticleModel articleModel = ArticleModel(
              image: article['urlToImage'],
              title: article['title'],
              subtitle: article['description ']);
          articleslist.add(articleModel);
        }
        return articleslist;
      } catch (e) {
        return [];
      }
    });
  }
}
