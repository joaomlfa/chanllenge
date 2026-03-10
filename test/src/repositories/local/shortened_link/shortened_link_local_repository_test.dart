import 'package:mocktail/mocktail.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';
import 'package:nubank_challenge/src/repositories/local/shortened_link/shortened_link_local_repository.dart';
import 'package:sqflite/sqflite.dart';

import '../../../mocks/data/db_lite_mock.dart';

void main() {
  group('ShortenedLinkLocalRepository', () {
    late ShortenedLinkLocalRepository repository;
    late DbLiteMock dbMock;

    setUp(() {
      dbMock = DbLiteMock();
      repository = ShortenedLinkLocalRepository(dataBase: dbMock);
    });

    test('getShortenedLinks returns list on success', () async {
      final maps = [
        {
          'alias': 'a',
          'original_url': 'https://orig.test/a',
          'shortened_url': 'https://short.ly/a',
        },
      ];

      when(() => dbMock.query('shortened')).thenAnswer((_) async => maps);

      final result = await repository.getShortenedLinks();

      result.fold(
        (l) => fail('Expected success but got failure: ${l.message}'),
        (r) {
          expect(r, isNotEmpty);
          expect(r.first.alias, 'a');
          expect(r.first.originalUrl.toString(), 'https://orig.test/a');
        },
      );
    });

    test('getShortenedLinks returns FailureModel on exception', () async {
      when(() => dbMock.query('shortened')).thenThrow(Exception('db error'));

      final result = await repository.getShortenedLinks();

      result.fold(
        (l) => expect(l.message, contains('db error')),
        (r) => fail('Expected failure but got success'),
      );
    });

    test('saveShortenedLink returns link on success', () async {
      final link = ShortenLinkModel(
        alias: 'b',
        originalUrl: Uri.parse('https://orig.test/b'),
        shortenedUrl: Uri.parse('https://short.ly/b'),
      );

      when(
        () => dbMock.insert(
          any(),
          any(),
          conflictAlgorithm: any(named: 'conflictAlgorithm'),
        ),
      ).thenAnswer((_) async => 1);

      final result = await repository.saveShortenedLink(link);

      result.fold(
        (l) => fail('Expected success but got failure: ${l.message}'),
        (r) => expect(r.alias, 'b'),
      );

      // verify insert was called with the correct arguments
      verify(
        () => dbMock.insert(
          'shortened',
          link.toJson(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        ),
      ).called(1);
    });

    test('saveShortenedLink returns FailureModel on exception', () async {
      final link = ShortenLinkModel(
        alias: 'c',
        originalUrl: Uri.parse('https://orig.test/c'),
        shortenedUrl: Uri.parse('https://short.ly/c'),
      );

      when(
        () => dbMock.insert(
          any(),
          any(),
          conflictAlgorithm: any(named: 'conflictAlgorithm'),
        ),
      ).thenThrow(Exception('insert failed'));

      final result = await repository.saveShortenedLink(link);

      result.fold(
        (l) => expect(l.message, contains('insert failed')),
        (r) => fail('Expected failure but got success'),
      );
    });
  });
}
