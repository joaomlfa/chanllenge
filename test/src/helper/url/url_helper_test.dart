import 'package:flutter_test/flutter_test.dart';
import 'package:nubank_challenge/src/helper/url/url_helper.dart';

void main() {
  group('UrlHelper.isValidShortenableUrl', () {
    test('returns true for valid http url', () {
      expect(UrlHelper.isValidShortenableUrl('http://example.com'), isTrue);
    });

    test('returns true for valid https url', () {
      expect(UrlHelper.isValidShortenableUrl('https://google.com.br'), isTrue);
    });

    test('returns false for unsupported scheme (ftp)', () {
      expect(UrlHelper.isValidShortenableUrl('ftp://example.com'), isFalse);
    });

    test('returns false for relative urls or missing host', () {
      expect(UrlHelper.isValidShortenableUrl('/some/path'), isFalse);
      expect(UrlHelper.isValidShortenableUrl('http://'), isFalse);
    });

    test('returns false for empty or null input', () {
      expect(UrlHelper.isValidShortenableUrl(''), isFalse);
      expect(UrlHelper.isValidShortenableUrl(null), isFalse);
    });

    test('trims input and accepts uppercase scheme', () {
      expect(
        UrlHelper.isValidShortenableUrl('  HTTPS://EXAMPLE.COM/path '),
        isTrue,
      );
    });
  });
}
