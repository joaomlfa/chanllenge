import 'package:json_annotation/json_annotation.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart'
    show UriConverter;

part 'received_url_model.g.dart';

@JsonSerializable()
class ReceivedUrlModel {
  @JsonKey(name: 'url')
  @UriConverter()
  final Uri url;

  const ReceivedUrlModel({required this.url});

  factory ReceivedUrlModel.fromJson(Map<String, dynamic> json) =>
      _$ReceivedUrlModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReceivedUrlModelToJson(this);
}
