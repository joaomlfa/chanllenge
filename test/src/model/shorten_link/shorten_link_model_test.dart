import 'package:flutter_test/flutter_test.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';

void main() {
  group('ShortenLinkModel', () {
    test(
      'fromApiResponse parses _links format and toApiJson returns same structure',
      () {
        final json = {
          'alias': 'abc123',
          '_links': {
            'self': 'https://example.com/original/path',
            'short': 'https://short.ly/abc123',
          },
        };

        final model = ShortenLinkModel.fromApiResponse(json);

        expect(model.alias, 'abc123');
        expect(
          model.originalUrl,
          Uri.parse('https://example.com/original/path'),
        );
        expect(model.shortenedUrl, Uri.parse('https://short.ly/abc123'));

        final apiJson = model.toApiJson();
        expect(apiJson['alias'], 'abc123');
        expect(apiJson['_links'], isA<Map>());
        expect(apiJson['_links']['self'], 'https://example.com/original/path');
        expect(apiJson['_links']['short'], 'https://short.ly/abc123');
      },
    );

    test(
      'fromApiResponse throws FormatException when _links missing or invalid',
      () {
        final jsonMissingLinks = {'alias': 'no_links'};
        expect(
          () => ShortenLinkModel.fromApiResponse(jsonMissingLinks),
          throwsFormatException,
        );

        final jsonInvalidUrls = {
          'alias': 'bad',
          '_links': {'self': 'not a url', 'short': 'also not a url'},
        };

        // With stricter UriConverter we expect a FormatException for invalid URLs
        expect(
          () => ShortenLinkModel.fromApiResponse(jsonInvalidUrls),
          throwsFormatException,
        );
      },
    );
  });
}
