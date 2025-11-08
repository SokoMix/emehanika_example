// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'news_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Source _$SourceFromJson(Map<String, dynamic> json) =>
    Source(id: json['id'] as String?, name: json['name'] as String);

Map<String, dynamic> _$SourceToJson(Source instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

NewsModel _$NewsModelFromJson(Map<String, dynamic> json) => NewsModel(
  source: Source.fromJson(json['source'] as Map<String, dynamic>),
  title: json['title'] as String,
  description: json['description'] as String?,
  urlToImage: json['urlToImage'] as String?,
  content: json['content'] as String?,
  publishedAt: NewsModel._dateFromJson(json['publishedAt'] as String),
);

Map<String, dynamic> _$NewsModelToJson(NewsModel instance) => <String, dynamic>{
  'source': instance.source,
  'title': instance.title,
  'description': instance.description,
  'urlToImage': instance.urlToImage,
  'content': instance.content,
  'publishedAt': NewsModel._dateToJson(instance.publishedAt),
};
