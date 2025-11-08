import 'package:emehanika_example/core/di/locator.dart';
import 'package:emehanika_example/core/logger/app_logger.dart';
import 'package:emehanika_example/features/news/data/news_api.dart';
import 'package:emehanika_example/features/news/domain/news_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'news_bloc.freezed.dart';

enum PaginationStatus { hasData, loading, empty }

enum Category {
  @JsonValue('business') business,
  @JsonValue('general') general,
  @JsonValue('science') science,
  @JsonValue('health') health,
  @JsonValue('entertainment') entertainment,
  @JsonValue('sports') sports,
  @JsonValue('technology') technology,
}

@Freezed(copyWith: false)
sealed class NewsEvent with _$NewsEvent {
  const NewsEvent._();

  const factory NewsEvent.fetchNews() = _FetchNewsEvent;

  const factory NewsEvent.chooseCategory({Category? category}) = _ChooseCategory;

  const factory NewsEvent.setSearchQuery(String? query) = _SetSearchQuery;
}

@freezed
abstract class NewsState with _$NewsState {
  const factory NewsState({
    @Default([]) List<NewsModel> news,
    @Default(1) int page,
    @Default(PaginationStatus.hasData) PaginationStatus paginationStatus,
    @Default(null) Category? category,
    @Default(null) String? searchQuery,
  }) = _NewsState;
}

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  NewsBloc({required NewsApi newsApi})
      : _newsApi = newsApi,
        _logger = locator<AppLogger>(),
        super(const NewsState()) {
    on<NewsEvent>(
      (event, emit) => switch (event) {
        _FetchNewsEvent() => _onFetchNewsEvent(event, emit),
        _ChooseCategory() => _onChooseCategory(event, emit),
        _SetSearchQuery() => _onSetSearchQuery(event, emit),
      },
    );
  }

  final NewsApi _newsApi;
  final AppLogger _logger;

  Future<void> _onFetchNewsEvent(_FetchNewsEvent event, Emitter<NewsState> emit) async {
    if (state.paginationStatus == PaginationStatus.empty || state.paginationStatus == PaginationStatus.loading) {
      return;
    }
    emit(state.copyWith(paginationStatus: PaginationStatus.loading));
    _logger.d('Fetching news: page=${state.page}, category=${state.category}, searchQuery=${state.searchQuery}');
    try {
      final data = await _newsApi.getNews(page: state.page, category: state.category, searchQuery: state.searchQuery);
      if (data.isEmpty) {
        _logger.i('No more news available');
        emit(state.copyWith(paginationStatus: PaginationStatus.empty));
        return;
      }
      _logger.i('Successfully fetched ${data.length} news items');
      emit(state.copyWith(
        news: [...state.news, ...data],
        page: state.page + 1,
        paginationStatus: PaginationStatus.hasData,
      ));
    } catch (e, st) {
      _logger.e('Error fetching news', e, st);
      emit(state.copyWith(paginationStatus: PaginationStatus.hasData));
    }
  }

  Future<void> _onChooseCategory(_ChooseCategory event, Emitter<NewsState> emit) async {
    _logger.d('Category changed to: ${event.category}');
    emit(state.copyWith(page: 1, news: [], paginationStatus: PaginationStatus.hasData, category: event.category));
    add(const NewsEvent.fetchNews());
  }

  Future<void> _onSetSearchQuery(_SetSearchQuery event, Emitter<NewsState> emit) async {
    _logger.d('Search query changed to: ${event.query}');
    emit(state.copyWith(page: 1, news: [], paginationStatus: PaginationStatus.hasData, searchQuery: event.query));
    add(const NewsEvent.fetchNews());
  }
}
