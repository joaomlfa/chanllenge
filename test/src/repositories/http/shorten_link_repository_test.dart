import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nubank_challenge/src/config/exception/http_client_base_exception.dart';
import 'package:nubank_challenge/src/repositories/http/shorten_link/shorten_link_repository.dart';

import '../../mocks/config/http/http_client_base_mock.dart';
import '../../mocks/config/translate/translate_mock.dart';

void main() {
  group('ShortenLinkRepository', () {
    late ShortenLinkRepository repository;
    late HttpClientBaseMock httpClientMock;
    late TranslateMock translateMock;

    setUp(() {
      httpClientMock = HttpClientBaseMock();
      translateMock = TranslateMock();
      repository = ShortenLinkRepository(
        http: httpClientMock,
        translations: translateMock,
      );

      // Default translation
      when(() => translateMock.serverError).thenReturn('Server error');
    });

    test('shortenLink returns ShortenLinkModel on 200', () async {
      final responseData = {
        'alias': 'abc',
        '_links': {
          'self': 'https://orig.test',
          'short': 'https://short.ly/abc',
        },
      };

      final dioResponse = Response(
        requestOptions: RequestOptions(path: '/shorten'),
        data: responseData,
        statusCode: 200,
      );

      when(
        () => httpClientMock.post(any(), data: any(named: 'data')),
      ).thenAnswer((_) async => dioResponse);

      final result = await repository.shortenLink('https://orig.test');

      result.fold(
        (l) => fail('Expected success but got failure: ${l.message}'),
        (r) {
          expect(r.alias, 'abc');
          expect(r.originalUrl.toString(), 'https://orig.test');
          expect(r.shortenedUrl.toString(), 'https://short.ly/abc');
        },
      );
    });

    test('shortenLink returns FailureModel on non-200', () async {
      final dioResponse = Response(
        requestOptions: RequestOptions(path: '/shorten'),
        data: {},
        statusCode: 500,
      );

      when(
        () => httpClientMock.post(any(), data: any(named: 'data')),
      ).thenAnswer((_) async => dioResponse);

      final result = await repository.shortenLink('https://orig.test');

      result.fold(
        (l) => expect(l.message, 'Server error'),
        (r) => fail('Expected failure but got success'),
      );
    });

    test('retrieveLink returns ReceivedUrlModel on 200', () async {
      final responseData = {'url': 'https://example.com/orig'};

      final dioResponse = Response(
        requestOptions: RequestOptions(path: '/retrieve/1'),
        data: responseData,
        statusCode: 200,
      );

      when(
        () => httpClientMock.get(any()),
      ).thenAnswer((_) async => dioResponse);

      final result = await repository.retrieveLink('1');

      result.fold(
        (l) => fail('Expected success but got failure: ${l.message}'),
        (r) => expect(r.url.toString(), 'https://example.com/orig'),
      );
    });

    test('retrieveLink returns FailureModel on non-200', () async {
      final dioResponse = Response(
        requestOptions: RequestOptions(path: '/retrieve/1'),
        data: {},
        statusCode: 404,
      );

      when(
        () => httpClientMock.get(any()),
      ).thenAnswer((_) async => dioResponse);

      final result = await repository.retrieveLink('1');

      result.fold(
        (l) => expect(l.message, 'Server error'),
        (r) => fail('Expected failure but got success'),
      );
    });

    test(
      'shortenLink handles HttpClientBaseException and returns FailureModel',
      () async {
        // Simulate DioException thrown by HttpClientBase which gets wrapped
        final dioError = DioException(
          requestOptions: RequestOptions(path: '/shorten'),
        );
        final httpEx = HttpClientBaseException.fromDioError(dioError);

        when(
          () => httpClientMock.post(any(), data: any(named: 'data')),
        ).thenThrow(httpEx);

        final result = await repository.shortenLink('https://orig.test');

        result.fold(
          (l) => expect(l.message, isNotEmpty),
          (r) => fail('Expected failure but got success'),
        );
      },
    );

    test(
      'retrieveLink handles HttpClientBaseException and returns FailureModel',
      () async {
        final dioError = DioException(
          requestOptions: RequestOptions(path: '/retrieve/1'),
        );
        final httpEx = HttpClientBaseException.fromDioError(dioError);

        when(() => httpClientMock.get(any())).thenThrow(httpEx);

        final result = await repository.retrieveLink('1');

        result.fold(
          (l) => expect(l.message, isNotEmpty),
          (r) => fail('Expected failure but got success'),
        );
      },
    );
  });
}
