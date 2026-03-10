// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shorten_link_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShortenLinkModel _$ShortenLinkModelFromJson(
  Map<String, dynamic> json,
) => ShortenLinkModel(
  alias: json['alias'] as String,
  originalUrl: const UriConverter().fromJson(json['original_url'] as String),
  shortenedUrl: const UriConverter().fromJson(json['shortened_url'] as String),
);

Map<String, dynamic> _$ShortenLinkModelToJson(ShortenLinkModel instance) =>
    <String, dynamic>{
      'alias': instance.alias,
      'original_url': const UriConverter().toJson(instance.originalUrl),
      'shortened_url': const UriConverter().toJson(instance.shortenedUrl),
    };
