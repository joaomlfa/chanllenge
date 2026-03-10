import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'shorten_link_model.g.dart';

@JsonSerializable()
class ShortenLinkModel extends Equatable {
  final String alias;

  @JsonKey(name: 'original_url')
  @UriConverter()
  final Uri originalUrl;

  @JsonKey(name: 'shortened_url')
  @UriConverter()
  final Uri shortenedUrl;

  const ShortenLinkModel({
    required this.alias,
    required this.originalUrl,
    required this.shortenedUrl,
  });

  factory ShortenLinkModel.fromJson(Map<String, dynamic> json) =>
      _$ShortenLinkModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShortenLinkModelToJson(this);

  factory ShortenLinkModel.fromApiResponse(Map<String, dynamic> json) {
    final alias = json['alias'] as String?;
    final links = json['_links'] as Map<String, dynamic>?;

    if (alias == null) {
      throw FormatException("Resposta inválida: 'alias' ausente");
    }
    if (links == null) {
      throw FormatException("Resposta inválida: '_links' ausente");
    }

    final original = links['self'] as String?;
    final short = links['short'] as String?;
    if (original == null || short == null) {
      throw FormatException(
        "Resposta inválida: '_links' deve conter 'self' e 'short'",
      );
    }

    final transformed = {
      'alias': alias,
      'original_url': original,
      'shortened_url': short,
    };

    return ShortenLinkModel.fromJson(transformed);
  }

  Map<String, dynamic> toApiJson() => {
    'alias': alias,
    '_links': {
      'self': originalUrl.toString(),
      'short': shortenedUrl.toString(),
    },
  };
  @override
  List<Object?> get props => [alias, originalUrl, shortenedUrl];

  @override
  String toString() =>
      'ShortenLinkModel(alias: $alias, originalUrl: $originalUrl, shortenedUrl: $shortenedUrl)';
}

class UriConverter implements JsonConverter<Uri, String> {
  const UriConverter();

  @override
  Uri fromJson(String json) {
    final uri = Uri.tryParse(json);
    if (uri == null || !uri.isAbsolute) {
      throw FormatException('URL inválida: $json');
    }

    final scheme = uri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') {
      throw FormatException('Esquema de URL não permitido: $scheme');
    }

    return uri;
  }

  @override
  String toJson(Uri object) => object.toString();
}
