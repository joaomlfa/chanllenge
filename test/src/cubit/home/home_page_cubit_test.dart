import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nubank_challenge/src/cubit/home/home_page_cubit.dart';
import 'package:nubank_challenge/src/config/failure/failure_model.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';
import 'package:nubank_challenge/src/service/shorten_link/shorten_link_service_interface.dart';
import 'package:nubank_challenge/src/service/shortened_link_local/shortened_link_local_service_interface.dart';

class MockShortenLinkService extends Mock implements IShortenLinkService {}

class MockShortenedLinkLocalService extends Mock
    implements IShortenedLinkLocalService {}

void main() {
  late MockShortenLinkService shortenService;
  late MockShortenedLinkLocalService localService;

  setUp(() {
    shortenService = MockShortenLinkService();
    localService = MockShortenedLinkLocalService();
  });

  setUpAll(() {
    registerFallbackValue(
      ShortenLinkModel(
        alias: 'fallback',
        shortenedUrl: Uri.parse('https://short.ly/fallback'),
        originalUrl: Uri.parse('https://example.com/fallback'),
      ),
    );
  });

  tearDown(() {
    reset(shortenService);
    reset(localService);
  });

  blocTest<HomePageCubit, HomePageState>(
    'shortenLink success emits loading then success and updates links',
    setUp: () {
      final link = ShortenLinkModel(
        alias: 'abc123',
        shortenedUrl: Uri.parse('https://short.ly/abc123'),
        originalUrl: Uri.parse('https://example.com/original'),
      );

      when(
        () => shortenService.shortenLink(any()),
      ).thenAnswer((_) async => Right(link));
      when(
        () => localService.saveShortenedLink(any()),
      ).thenAnswer((_) async => Right(link));
    },
    build: () => HomePageCubit(
      shortenLinkService: shortenService,
      shortenedLinkLocalService: localService,
    ),
    act: (cubit) => cubit.shortenLink('https://example.com/original'),
    expect: () => [
      predicate<HomePageState>((s) => s.isLoading == true && s.failure == null),
      predicate<HomePageState>(
        (s) =>
            s.isLoading == false && s.isSuccess == true && s.links.isNotEmpty,
      ),
    ],
    verify: (cubit) {
      expect(cubit.state.isSuccess, isTrue);
      expect(cubit.state.links.first.alias, 'abc123');
      verify(() => localService.saveShortenedLink(any())).called(1);
    },
  );

  blocTest<HomePageCubit, HomePageState>(
    'shortenLink failure emits loading then failure',
    setUp: () {
      final failure = FailureModel(message: 'error');
      when(
        () => shortenService.shortenLink(any()),
      ).thenAnswer((_) async => Left(failure));
    },
    build: () => HomePageCubit(
      shortenLinkService: shortenService,
      shortenedLinkLocalService: localService,
    ),
    act: (cubit) => cubit.shortenLink('https://example.com/original'),
    expect: () => [
      predicate<HomePageState>((s) => s.isLoading == true && s.failure == null),
      predicate<HomePageState>(
        (s) => s.isLoading == false && s.failure != null,
      ),
    ],
    verify: (cubit) {
      expect(cubit.state.isSuccess, isFalse);
      expect(cubit.state.failure, isNotNull);
    },
  );

  blocTest<HomePageCubit, HomePageState>(
    'getShortenedLinks success emits loading then provides links',
    setUp: () {
      final links = [
        ShortenLinkModel(
          alias: 'a',
          shortenedUrl: Uri.parse('https://short.ly/a'),
          originalUrl: Uri.parse('https://example.com/a'),
        ),
      ];

      when(
        () => localService.getShortenedLinks(),
      ).thenAnswer((_) async => Right(links));
    },
    build: () => HomePageCubit(
      shortenLinkService: shortenService,
      shortenedLinkLocalService: localService,
    ),
    act: (cubit) => cubit.getShortenedLinks(),
    expect: () => [
      predicate<HomePageState>((s) => s.isLoading == true && s.failure == null),
      predicate<HomePageState>(
        (s) => s.isLoading == false && s.links.length == 1,
      ),
    ],
    verify: (cubit) {
      expect(cubit.state.links, hasLength(1));
    },
  );
}
