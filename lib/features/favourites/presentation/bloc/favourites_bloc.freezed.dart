// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favourites_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FavouritesEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavouritesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FavouritesEvent()';
}


}




/// Adds pattern-matching-related methods to [FavouritesEvent].
extension FavouritesEventPatterns on FavouritesEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _RestoreNewsEvent value)?  restoreNews,TResult Function( _AddFavouriteEvent value)?  addFavourite,TResult Function( _RemoveFavouriteEvent value)?  removeFavourite,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RestoreNewsEvent() when restoreNews != null:
return restoreNews(_that);case _AddFavouriteEvent() when addFavourite != null:
return addFavourite(_that);case _RemoveFavouriteEvent() when removeFavourite != null:
return removeFavourite(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _RestoreNewsEvent value)  restoreNews,required TResult Function( _AddFavouriteEvent value)  addFavourite,required TResult Function( _RemoveFavouriteEvent value)  removeFavourite,}){
final _that = this;
switch (_that) {
case _RestoreNewsEvent():
return restoreNews(_that);case _AddFavouriteEvent():
return addFavourite(_that);case _RemoveFavouriteEvent():
return removeFavourite(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _RestoreNewsEvent value)?  restoreNews,TResult? Function( _AddFavouriteEvent value)?  addFavourite,TResult? Function( _RemoveFavouriteEvent value)?  removeFavourite,}){
final _that = this;
switch (_that) {
case _RestoreNewsEvent() when restoreNews != null:
return restoreNews(_that);case _AddFavouriteEvent() when addFavourite != null:
return addFavourite(_that);case _RemoveFavouriteEvent() when removeFavourite != null:
return removeFavourite(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  restoreNews,TResult Function( NewsModel news)?  addFavourite,TResult Function( NewsModel news)?  removeFavourite,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RestoreNewsEvent() when restoreNews != null:
return restoreNews();case _AddFavouriteEvent() when addFavourite != null:
return addFavourite(_that.news);case _RemoveFavouriteEvent() when removeFavourite != null:
return removeFavourite(_that.news);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  restoreNews,required TResult Function( NewsModel news)  addFavourite,required TResult Function( NewsModel news)  removeFavourite,}) {final _that = this;
switch (_that) {
case _RestoreNewsEvent():
return restoreNews();case _AddFavouriteEvent():
return addFavourite(_that.news);case _RemoveFavouriteEvent():
return removeFavourite(_that.news);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  restoreNews,TResult? Function( NewsModel news)?  addFavourite,TResult? Function( NewsModel news)?  removeFavourite,}) {final _that = this;
switch (_that) {
case _RestoreNewsEvent() when restoreNews != null:
return restoreNews();case _AddFavouriteEvent() when addFavourite != null:
return addFavourite(_that.news);case _RemoveFavouriteEvent() when removeFavourite != null:
return removeFavourite(_that.news);case _:
  return null;

}
}

}

/// @nodoc


class _RestoreNewsEvent extends FavouritesEvent {
  const _RestoreNewsEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestoreNewsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FavouritesEvent.restoreNews()';
}


}




/// @nodoc


class _AddFavouriteEvent extends FavouritesEvent {
  const _AddFavouriteEvent({required this.news}): super._();
  

 final  NewsModel news;




@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddFavouriteEvent&&(identical(other.news, news) || other.news == news));
}


@override
int get hashCode => Object.hash(runtimeType,news);

@override
String toString() {
  return 'FavouritesEvent.addFavourite(news: $news)';
}


}




/// @nodoc


class _RemoveFavouriteEvent extends FavouritesEvent {
  const _RemoveFavouriteEvent({required this.news}): super._();
  

 final  NewsModel news;




@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveFavouriteEvent&&(identical(other.news, news) || other.news == news));
}


@override
int get hashCode => Object.hash(runtimeType,news);

@override
String toString() {
  return 'FavouritesEvent.removeFavourite(news: $news)';
}


}




/// @nodoc
mixin _$FavouritesState {

 List<NewsModel> get news;
/// Create a copy of FavouritesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavouritesStateCopyWith<FavouritesState> get copyWith => _$FavouritesStateCopyWithImpl<FavouritesState>(this as FavouritesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavouritesState&&const DeepCollectionEquality().equals(other.news, news));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(news));

@override
String toString() {
  return 'FavouritesState(news: $news)';
}


}

/// @nodoc
abstract mixin class $FavouritesStateCopyWith<$Res>  {
  factory $FavouritesStateCopyWith(FavouritesState value, $Res Function(FavouritesState) _then) = _$FavouritesStateCopyWithImpl;
@useResult
$Res call({
 List<NewsModel> news
});




}
/// @nodoc
class _$FavouritesStateCopyWithImpl<$Res>
    implements $FavouritesStateCopyWith<$Res> {
  _$FavouritesStateCopyWithImpl(this._self, this._then);

  final FavouritesState _self;
  final $Res Function(FavouritesState) _then;

/// Create a copy of FavouritesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? news = null,}) {
  return _then(_self.copyWith(
news: null == news ? _self.news : news // ignore: cast_nullable_to_non_nullable
as List<NewsModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [FavouritesState].
extension FavouritesStatePatterns on FavouritesState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavouritesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavouritesState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavouritesState value)  $default,){
final _that = this;
switch (_that) {
case _FavouritesState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavouritesState value)?  $default,){
final _that = this;
switch (_that) {
case _FavouritesState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NewsModel> news)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavouritesState() when $default != null:
return $default(_that.news);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NewsModel> news)  $default,) {final _that = this;
switch (_that) {
case _FavouritesState():
return $default(_that.news);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NewsModel> news)?  $default,) {final _that = this;
switch (_that) {
case _FavouritesState() when $default != null:
return $default(_that.news);case _:
  return null;

}
}

}

/// @nodoc


class _FavouritesState implements FavouritesState {
  const _FavouritesState({final  List<NewsModel> news = const []}): _news = news;
  

 final  List<NewsModel> _news;
@override@JsonKey() List<NewsModel> get news {
  if (_news is EqualUnmodifiableListView) return _news;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_news);
}


/// Create a copy of FavouritesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavouritesStateCopyWith<_FavouritesState> get copyWith => __$FavouritesStateCopyWithImpl<_FavouritesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavouritesState&&const DeepCollectionEquality().equals(other._news, _news));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_news));

@override
String toString() {
  return 'FavouritesState(news: $news)';
}


}

/// @nodoc
abstract mixin class _$FavouritesStateCopyWith<$Res> implements $FavouritesStateCopyWith<$Res> {
  factory _$FavouritesStateCopyWith(_FavouritesState value, $Res Function(_FavouritesState) _then) = __$FavouritesStateCopyWithImpl;
@override @useResult
$Res call({
 List<NewsModel> news
});




}
/// @nodoc
class __$FavouritesStateCopyWithImpl<$Res>
    implements _$FavouritesStateCopyWith<$Res> {
  __$FavouritesStateCopyWithImpl(this._self, this._then);

  final _FavouritesState _self;
  final $Res Function(_FavouritesState) _then;

/// Create a copy of FavouritesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? news = null,}) {
  return _then(_FavouritesState(
news: null == news ? _self._news : news // ignore: cast_nullable_to_non_nullable
as List<NewsModel>,
  ));
}


}

// dart format on
