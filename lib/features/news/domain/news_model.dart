import 'package:json_annotation/json_annotation.dart';

part 'news_model.g.dart';

@JsonSerializable()
class Source {
  const Source({this.id, required this.name});

  final String? id;
  final String name;

  factory Source.fromJson(Map<String, dynamic> json) => _$SourceFromJson(json);

  Map<String, dynamic> toJson() => _$SourceToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Source &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name;

  @override
  int get hashCode => Object.hash(id, name);
}

@JsonSerializable()
class NewsModel {
  const NewsModel({
    required this.source,
    required this.title,
    this.description,
    required this.urlToImage,
    required this.content,
    required this.publishedAt,
  });

  final Source source;
  final String title;
  final String? description;
  final String? urlToImage;
  final String? content;
  @JsonKey(fromJson: _dateFromJson, toJson: _dateToJson)
  final DateTime publishedAt;

  factory NewsModel.fromJson(Map<String, dynamic> json) => _$NewsModelFromJson(json);

  Map<String, dynamic> toJson() => _$NewsModelToJson(this);

  static DateTime _dateFromJson(String date) => DateTime.parse(date);

  static String _dateToJson(DateTime date) => date.toIso8601String();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NewsModel &&
          runtimeType == other.runtimeType &&
          source == other.source &&
          title == other.title &&
          description == other.description &&
          urlToImage == other.urlToImage &&
          content == other.content &&
          publishedAt == other.publishedAt;

  @override
  int get hashCode => Object.hash(
        source,
        title,
        description,
        urlToImage,
        content,
        publishedAt,
      );
}
