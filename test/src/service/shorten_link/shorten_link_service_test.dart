import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nubank_challenge/src/config/failure/failure_model.dart';
// models used indirectly by the mock
import 'package:nubank_challenge/src/repositories/http/shorten_link/shorten_link_repository_interface.dart';
import 'package:nubank_challenge/src/service/shorten_link/shorten_link_service.dart';

import '../../mocks/repository/http/shorten_link_repository_mock.dart';

class _RepoMock extends Mock implements IShortenLinkRepository {}

void main() {
  group('ShortenLinkService', () {
    test('shortenLink delegates to repository and returns success', () async {
      final repo = ShortenLinkRepositoryMock();
      final service = ShortenLinkService(repository: repo);

      final result = await service.shortenLink('https://example.com/test');

      result.fold((l) => fail('Expected success'), (r) {
        expect(r.alias, 'abc123');
        expect(r.shortenedUrl.toString(), contains('short.ly'));
        expect(r.originalUrl.toString(), 'https://example.com/test');
      });
    });

    test('retrieveLink delegates to repository and returns success', () async {
      final repo = ShortenLinkRepositoryMock();
      final service = ShortenLinkService(repository: repo);

      final result = await service.retrieveLink('id1');

      result.fold((l) => fail('Expected success'), (r) {
        expect(r.url.toString(), 'https://example.com/id1');
      });
    });

    test('shortenLink returns failure when repository returns Left', () async {
      final repo = _RepoMock();
      final service = ShortenLinkService(repository: repo);

      when(
        () => repo.shortenLink(any()),
      ).thenAnswer((_) async => Left(const FailureModel(message: 'fail')));

      final result = await service.shortenLink('https://x');
      result.fold(
        (l) => expect(l.message, 'fail'),
        (r) => fail('Expected failure'),
      );
    });

    test('retrieveLink returns failure when repository returns Left', () async {
      final repo = _RepoMock();
      final service = ShortenLinkService(repository: repo);

      when(
        () => repo.retrieveLink(any()),
      ).thenAnswer((_) async => Left(const FailureModel(message: 'not found')));

      final result = await service.retrieveLink('id');
      result.fold(
        (l) => expect(l.message, 'not found'),
        (r) => fail('Expected failure'),
      );
    });
  });
}
