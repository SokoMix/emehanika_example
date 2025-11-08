import 'package:emehanika_example/features/news/domain/news_model.dart';

abstract class FavouritesSharedPrefs {
  Future<void> saveNews({required List<NewsModel> news});
  List<NewsModel> getNews();
}