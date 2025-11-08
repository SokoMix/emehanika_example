import 'package:emehanika_example/core/di/locator.dart';
import 'package:emehanika_example/core/dio/dio_instance.dart';
import 'package:emehanika_example/features/news/data/news_api.dart';
import 'package:emehanika_example/features/news/domain/news_model.dart';
import 'package:emehanika_example/features/news/presentation/bloc/news_bloc.dart';

class NewsApiImpl implements NewsApi {
  final _dio = locator<DioInstance>().dio;
  
  @override
  Future<List<NewsModel>> getNews({required int page, Category? category, String? searchQuery}) async {
    final queryParameters = <String, dynamic>{
      'pageSize': 20,
      'page': page,
      'country': 'us',
    };

    if (searchQuery != null && searchQuery.isNotEmpty) {
      queryParameters['q'] = searchQuery;
    }

    if (category != null) {
      queryParameters['category'] = category.name;
    }

    final resp = await _dio.get('top-headlines', queryParameters: queryParameters);

    return (resp.data['articles']).map<NewsModel>((var e) => NewsModel.fromJson(e)).toList();
  }
}