import 'package:flutter_test/flutter_test.dart';
import 'package:nubank_challenge/src/model/received_url/received_url_model.dart';

void main() {
  group('ReceivedUrlModel', () {
    test('fromJson parses url and toJson returns same string', () {
      final json = {'url': 'https://example.com/path'};
      final model = ReceivedUrlModel.fromJson(json);

      expect(model.url, Uri.parse('https://example.com/path'));

      final out = model.toJson();
      expect(out['url'], 'https://example.com/path');
    });

    test('fromJson throws when url field is missing', () {
      final json = <String, dynamic>{};
      expect(() => ReceivedUrlModel.fromJson(json), throwsA(isA<TypeError>()));
    });

    test('fromJson rejects non-absolute or non-http(s) urls', () {
      final json = {'url': 'not a url'};
      expect(() => ReceivedUrlModel.fromJson(json), throwsFormatException);
    });
  });
}
