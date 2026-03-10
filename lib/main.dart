import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:nubank_challenge/generated/l10n.dart';
import 'package:nubank_challenge/src/config/dependencies/dependencies.dart';
import 'package:nubank_challenge/src/cubit/cubit_provider.dart';
import 'package:nubank_challenge/src/pages/home/home_page.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Dependencies.registerInstances();
  await Dependencies.allReady();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('pt', 'BR'), Locale('en', 'US')],
      builder: EasyLoading.init(),
      home: MultiBlocProvider(
        providers: CubitProvider.providers,
        child: const HomePage(),
      ),
    );
  }
}
