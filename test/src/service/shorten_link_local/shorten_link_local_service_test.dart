import 'package:flutter_test/flutter_test.dart';
import 'package:nubank_challenge/src/service/shortened_link_local/shortened_link_local_service.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';

import '../../mocks/repository/local/shorten_link_local_repository_mock.dart';

void main() {
  late ShortenLinkLocalRepositoryMock repository;
  late ShortenedLinkLocalService service;

  setUp(() {
    repository = ShortenLinkLocalRepositoryMock();
    service = ShortenedLinkLocalService(repository: repository);
  });

  test('getShortenedLinks returns a list of ShortenLinkModel', () async {
    final result = await service.getShortenedLinks();

    result.fold((l) => fail('Expected success but got failure: $l'), (r) {
      expect(r, isA<List<ShortenLinkModel>>());
      expect(r.length, 2);
      expect(r[0].alias, 'abc123');
      expect(r[1].alias, 'def456');
    });
  });

  test('saveShortenedLink returns the saved ShortenLinkModel', () async {
    final link = ShortenLinkModel(
      alias: 'xyz789',
      shortenedUrl: Uri.parse('https://short.ly/xyz789'),
      originalUrl: Uri.parse('https://example.com/x'),
    );

    final result = await service.saveShortenedLink(link);

    result.fold((l) => fail('Expected success but got failure: $l'), (r) {
      expect(r, isA<ShortenLinkModel>());
      expect(r.alias, link.alias);
      expect(r.shortenedUrl.toString(), link.shortenedUrl.toString());
      expect(r.originalUrl.toString(), link.originalUrl.toString());
    });
  });
}
