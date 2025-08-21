import 'package:dio/dio.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/widget/news_listView_bilder.dart';

class NewsServices {
  final Dio dio;

  NewsServices(this.dio);

  Future<List<NewsModel>> getNews({required String category}) async {
    try {
  var response = await dio.get(
    'https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=54fc353f3bf04ffcb071221b3fe27e24',
  );
  
  Map<String, dynamic> jsonData = response.data;
  
  List<dynamic> news = jsonData['articles'];
  List<NewsModel> newslistModel = [];
  
  for (var element in news) {
    NewsModel newsmodel = NewsModel(
      image: element['urlToImage'],
      title: element['title'],
      subTitle: element['description'],
    );
    newslistModel.add(newsmodel);
  }
  return newslistModel;
} on Exception catch (e) {
  print("❌ Error fetching news: $e");
      return [];
}
  }
}

