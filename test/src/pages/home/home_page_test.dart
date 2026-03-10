import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:nubank_challenge/generated/l10n.dart';
import 'package:nubank_challenge/src/cubit/home/home_page_cubit.dart';
import 'package:nubank_challenge/src/pages/home/home_page.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';

class MockHomePageCubit extends Mock implements HomePageCubit {}

void main() {
  late MockHomePageCubit cubit;

  setUp(() {
    cubit = MockHomePageCubit();
  });

  testWidgets('renders input, button and header text', (tester) async {
    final initialState = HomePageState();

    when(() => cubit.state).thenReturn(initialState);
    when(
      () => cubit.stream,
    ).thenAnswer((_) => const Stream<HomePageState>.empty());
    when(() => cubit.getShortenedLinks()).thenReturn(null);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('pt', 'BR'), Locale('en', 'US')],
        builder: EasyLoading.init(),
        home: BlocProvider<HomePageCubit>.value(
          value: cubit,
          child: const HomePage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(TextFormField), findsOneWidget);
    expect(find.byType(FilledButton), findsOneWidget);
    expect(find.text(S.current.recentlyShortenedUrls), findsOneWidget);
  });

  testWidgets('displays list of shortened links', (tester) async {
    final link = ShortenLinkModel(
      alias: 'abc',
      shortenedUrl: Uri.parse('https://short.ly/abc'),
      originalUrl: Uri.parse('https://example.com/abc'),
    );

    final stateWithLinks = HomePageState(links: [link]);

    when(() => cubit.state).thenReturn(stateWithLinks);
    when(() => cubit.stream).thenAnswer((_) => Stream.value(stateWithLinks));
    when(() => cubit.getShortenedLinks()).thenReturn(null);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('pt', 'BR'), Locale('en', 'US')],
        builder: EasyLoading.init(),
        home: BlocProvider<HomePageCubit>.value(
          value: cubit,
          child: const HomePage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // original url displayed as title
    expect(find.text(link.originalUrl.toString()), findsOneWidget);
    // shortened url displayed as subtitle/button text
    expect(find.text(link.shortenedUrl.toString()), findsOneWidget);
  });

  testWidgets('shows validation snackbar when entering invalid url', (
    tester,
  ) async {
    final initialState = HomePageState();

    when(() => cubit.state).thenReturn(initialState);
    when(
      () => cubit.stream,
    ).thenAnswer((_) => const Stream<HomePageState>.empty());
    when(() => cubit.getShortenedLinks()).thenReturn(null);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('pt', 'BR'), Locale('en', 'US')],
        builder: EasyLoading.init(),
        home: BlocProvider<HomePageCubit>.value(
          value: cubit,
          child: const HomePage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // enter invalid url
    await tester.enterText(find.byType(TextFormField), 'not-a-url');
    await tester.tap(find.byType(FilledButton));
    await tester.pump();

    // SnackBar should show validation message
    expect(find.text(S.current.pleaseEnterValidUrl), findsOneWidget);
  });
}
