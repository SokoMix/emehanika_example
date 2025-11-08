import 'package:emehanika_example/features/favourites/data/favourites_shared_prefs.dart';
import 'package:emehanika_example/features/news/domain/news_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'favourites_bloc.freezed.dart';

@Freezed(copyWith: false)
sealed class FavouritesEvent with _$FavouritesEvent {
  const FavouritesEvent._();

  const factory FavouritesEvent.restoreNews() = _RestoreNewsEvent;

  const factory FavouritesEvent.addFavourite({required NewsModel news}) = _AddFavouriteEvent;

  const factory FavouritesEvent.removeFavourite({required NewsModel news}) = _RemoveFavouriteEvent;
}

@freezed
abstract class FavouritesState with _$FavouritesState {
  const factory FavouritesState({
    @Default([]) List<NewsModel> news,
  }) = _FavouritesState;
}

class FavouritesBloc extends Bloc<FavouritesEvent, FavouritesState> {
  FavouritesBloc({required FavouritesSharedPrefs favouritesSharedPrefs}) : _favouritesSharedPrefs = favouritesSharedPrefs, super(const FavouritesState()) {
    on<FavouritesEvent>(
          (event, emit) => switch (event) {
        _RestoreNewsEvent() => _onRestoreNewsEvent(event, emit),
        _AddFavouriteEvent() => _onAddFavouriteEvent(event, emit),
        _RemoveFavouriteEvent() => _onRemoveFavouriteEvent(event, emit),
      },
    );
    add(const FavouritesEvent.restoreNews());
  }

  final FavouritesSharedPrefs _favouritesSharedPrefs;

  void _onRestoreNewsEvent(_RestoreNewsEvent event, Emitter<FavouritesState> emit) {
    final news = _favouritesSharedPrefs.getNews();
    if (news.isEmpty) {
      return;
    }
    emit(state.copyWith(news: news));
  }

  Future<void> _onAddFavouriteEvent(_AddFavouriteEvent event, Emitter<FavouritesState> emit) async {
    emit(state.copyWith(news: [...state.news, event.news]));
    await _favouritesSharedPrefs.saveNews(news: state.news);
  }

  Future<void> _onRemoveFavouriteEvent(_RemoveFavouriteEvent event, Emitter<FavouritesState> emit) async {
    emit(state.copyWith(news: state.news.where((NewsModel news) => news != event.news).toList()));
    await _favouritesSharedPrefs.saveNews(news: state.news);
  }
}
