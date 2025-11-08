// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'news_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NewsEvent()';
}


}




/// Adds pattern-matching-related methods to [NewsEvent].
extension NewsEventPatterns on NewsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FetchNewsEvent value)?  fetchNews,TResult Function( _ChooseCategory value)?  chooseCategory,TResult Function( _SetSearchQuery value)?  setSearchQuery,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FetchNewsEvent() when fetchNews != null:
return fetchNews(_that);case _ChooseCategory() when chooseCategory != null:
return chooseCategory(_that);case _SetSearchQuery() when setSearchQuery != null:
return setSearchQuery(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FetchNewsEvent value)  fetchNews,required TResult Function( _ChooseCategory value)  chooseCategory,required TResult Function( _SetSearchQuery value)  setSearchQuery,}){
final _that = this;
switch (_that) {
case _FetchNewsEvent():
return fetchNews(_that);case _ChooseCategory():
return chooseCategory(_that);case _SetSearchQuery():
return setSearchQuery(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FetchNewsEvent value)?  fetchNews,TResult? Function( _ChooseCategory value)?  chooseCategory,TResult? Function( _SetSearchQuery value)?  setSearchQuery,}){
final _that = this;
switch (_that) {
case _FetchNewsEvent() when fetchNews != null:
return fetchNews(_that);case _ChooseCategory() when chooseCategory != null:
return chooseCategory(_that);case _SetSearchQuery() when setSearchQuery != null:
return setSearchQuery(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetchNews,TResult Function( Category? category)?  chooseCategory,TResult Function( String? query)?  setSearchQuery,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FetchNewsEvent() when fetchNews != null:
return fetchNews();case _ChooseCategory() when chooseCategory != null:
return chooseCategory(_that.category);case _SetSearchQuery() when setSearchQuery != null:
return setSearchQuery(_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetchNews,required TResult Function( Category? category)  chooseCategory,required TResult Function( String? query)  setSearchQuery,}) {final _that = this;
switch (_that) {
case _FetchNewsEvent():
return fetchNews();case _ChooseCategory():
return chooseCategory(_that.category);case _SetSearchQuery():
return setSearchQuery(_that.query);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetchNews,TResult? Function( Category? category)?  chooseCategory,TResult? Function( String? query)?  setSearchQuery,}) {final _that = this;
switch (_that) {
case _FetchNewsEvent() when fetchNews != null:
return fetchNews();case _ChooseCategory() when chooseCategory != null:
return chooseCategory(_that.category);case _SetSearchQuery() when setSearchQuery != null:
return setSearchQuery(_that.query);case _:
  return null;

}
}

}

/// @nodoc


class _FetchNewsEvent extends NewsEvent {
  const _FetchNewsEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchNewsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NewsEvent.fetchNews()';
}


}




/// @nodoc


class _ChooseCategory extends NewsEvent {
  const _ChooseCategory({this.category}): super._();
  

 final  Category? category;




@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChooseCategory&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,category);

@override
String toString() {
  return 'NewsEvent.chooseCategory(category: $category)';
}


}




/// @nodoc


class _SetSearchQuery extends NewsEvent {
  const _SetSearchQuery(this.query): super._();
  

 final  String? query;




@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetSearchQuery&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'NewsEvent.setSearchQuery(query: $query)';
}


}




/// @nodoc
mixin _$NewsState {

 List<NewsModel> get news; int get page; PaginationStatus get paginationStatus; Category? get category; String? get searchQuery;
/// Create a copy of NewsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewsStateCopyWith<NewsState> get copyWith => _$NewsStateCopyWithImpl<NewsState>(this as NewsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsState&&const DeepCollectionEquality().equals(other.news, news)&&(identical(other.page, page) || other.page == page)&&(identical(other.paginationStatus, paginationStatus) || other.paginationStatus == paginationStatus)&&(identical(other.category, category) || other.category == category)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(news),page,paginationStatus,category,searchQuery);

@override
String toString() {
  return 'NewsState(news: $news, page: $page, paginationStatus: $paginationStatus, category: $category, searchQuery: $searchQuery)';
}


}

/// @nodoc
abstract mixin class $NewsStateCopyWith<$Res>  {
  factory $NewsStateCopyWith(NewsState value, $Res Function(NewsState) _then) = _$NewsStateCopyWithImpl;
@useResult
$Res call({
 List<NewsModel> news, int page, PaginationStatus paginationStatus, Category? category, String? searchQuery
});




}
/// @nodoc
class _$NewsStateCopyWithImpl<$Res>
    implements $NewsStateCopyWith<$Res> {
  _$NewsStateCopyWithImpl(this._self, this._then);

  final NewsState _self;
  final $Res Function(NewsState) _then;

/// Create a copy of NewsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? news = null,Object? page = null,Object? paginationStatus = null,Object? category = freezed,Object? searchQuery = freezed,}) {
  return _then(_self.copyWith(
news: null == news ? _self.news : news // ignore: cast_nullable_to_non_nullable
as List<NewsModel>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,paginationStatus: null == paginationStatus ? _self.paginationStatus : paginationStatus // ignore: cast_nullable_to_non_nullable
as PaginationStatus,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as Category?,searchQuery: freezed == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NewsState].
extension NewsStatePatterns on NewsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewsState value)  $default,){
final _that = this;
switch (_that) {
case _NewsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewsState value)?  $default,){
final _that = this;
switch (_that) {
case _NewsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NewsModel> news,  int page,  PaginationStatus paginationStatus,  Category? category,  String? searchQuery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewsState() when $default != null:
return $default(_that.news,_that.page,_that.paginationStatus,_that.category,_that.searchQuery);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NewsModel> news,  int page,  PaginationStatus paginationStatus,  Category? category,  String? searchQuery)  $default,) {final _that = this;
switch (_that) {
case _NewsState():
return $default(_that.news,_that.page,_that.paginationStatus,_that.category,_that.searchQuery);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NewsModel> news,  int page,  PaginationStatus paginationStatus,  Category? category,  String? searchQuery)?  $default,) {final _that = this;
switch (_that) {
case _NewsState() when $default != null:
return $default(_that.news,_that.page,_that.paginationStatus,_that.category,_that.searchQuery);case _:
  return null;

}
}

}

/// @nodoc


class _NewsState implements NewsState {
  const _NewsState({final  List<NewsModel> news = const [], this.page = 1, this.paginationStatus = PaginationStatus.hasData, this.category = null, this.searchQuery = null}): _news = news;
  

 final  List<NewsModel> _news;
@override@JsonKey() List<NewsModel> get news {
  if (_news is EqualUnmodifiableListView) return _news;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_news);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  PaginationStatus paginationStatus;
@override@JsonKey() final  Category? category;
@override@JsonKey() final  String? searchQuery;

/// Create a copy of NewsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewsStateCopyWith<_NewsState> get copyWith => __$NewsStateCopyWithImpl<_NewsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewsState&&const DeepCollectionEquality().equals(other._news, _news)&&(identical(other.page, page) || other.page == page)&&(identical(other.paginationStatus, paginationStatus) || other.paginationStatus == paginationStatus)&&(identical(other.category, category) || other.category == category)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_news),page,paginationStatus,category,searchQuery);

@override
String toString() {
  return 'NewsState(news: $news, page: $page, paginationStatus: $paginationStatus, category: $category, searchQuery: $searchQuery)';
}


}

/// @nodoc
abstract mixin class _$NewsStateCopyWith<$Res> implements $NewsStateCopyWith<$Res> {
  factory _$NewsStateCopyWith(_NewsState value, $Res Function(_NewsState) _then) = __$NewsStateCopyWithImpl;
@override @useResult
$Res call({
 List<NewsModel> news, int page, PaginationStatus paginationStatus, Category? category, String? searchQuery
});




}
/// @nodoc
class __$NewsStateCopyWithImpl<$Res>
    implements _$NewsStateCopyWith<$Res> {
  __$NewsStateCopyWithImpl(this._self, this._then);

  final _NewsState _self;
  final $Res Function(_NewsState) _then;

/// Create a copy of NewsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? news = null,Object? page = null,Object? paginationStatus = null,Object? category = freezed,Object? searchQuery = freezed,}) {
  return _then(_NewsState(
news: null == news ? _self._news : news // ignore: cast_nullable_to_non_nullable
as List<NewsModel>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,paginationStatus: null == paginationStatus ? _self.paginationStatus : paginationStatus // ignore: cast_nullable_to_non_nullable
as PaginationStatus,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as Category?,searchQuery: freezed == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
