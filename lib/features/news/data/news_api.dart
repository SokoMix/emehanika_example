import 'package:emehanika_example/features/news/domain/news_model.dart';
import 'package:emehanika_example/features/news/presentation/bloc/news_bloc.dart';

abstract class NewsApi {
  Future<List<NewsModel>> getNews({required int page, Category? category, String? searchQuery});
}