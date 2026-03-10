import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:nubank_challenge/generated/l10n.dart';
import 'package:nubank_challenge/src/config/http/http_client_base.dart';
import 'package:nubank_challenge/src/data/local_database/db_lite.dart';
import 'package:nubank_challenge/src/repositories/http/shorten_link/shorten_link_repository.dart';
import 'package:nubank_challenge/src/repositories/http/shorten_link/shorten_link_repository_interface.dart';
import 'package:nubank_challenge/src/repositories/local/shortened_link/shortened_link_local_repository.dart';
import 'package:nubank_challenge/src/repositories/local/shortened_link/shortened_link_local_repository_interface.dart';
import 'package:nubank_challenge/src/service/shorten_link/shorten_link_service.dart';
import 'package:nubank_challenge/src/service/shorten_link/shorten_link_service_interface.dart';
import 'package:nubank_challenge/src/service/shortened_link_local/shortened_link_local_service.dart';
import 'package:nubank_challenge/src/service/shortened_link_local/shortened_link_local_service_interface.dart';
import 'package:sqflite/sqflite.dart';

class Dependencies {
  static final _getIt = GetIt.instance;
  static final _dio = Dio();

  Dependencies._();

  static T resolve<T extends Object>({String? instanceName}) =>
      _getIt.get<T>(instanceName: instanceName);
  static Future<void> allReady() => _getIt.allReady();

  static void registerInstances() {
    //config
    _getIt.registerSingleton<HttpClientBase>(HttpClientBase(_dio));
    _getIt.registerSingleton<S>(S());
    _getIt.registerSingletonAsync<Database>(
      () async => DbLite.instance.database,
    );

    //repositories
    _getIt.registerSingleton<IShortenLinkRepository>(
      ShortenLinkRepository(
        http: resolve<HttpClientBase>(),
        translations: resolve<S>(),
      ),
    );

    _getIt.registerSingletonWithDependencies<IShortenedLinkLocalRepository>(
      () => ShortenedLinkLocalRepository(dataBase: resolve<Database>()),
      dependsOn: [Database],
    );

    //Services
    _getIt.registerSingleton<IShortenLinkService>(
      ShortenLinkService(repository: resolve<IShortenLinkRepository>()),
    );

    _getIt.registerSingletonWithDependencies<IShortenedLinkLocalService>(
      () => ShortenedLinkLocalService(
        repository: resolve<IShortenedLinkLocalRepository>(),
      ),
      dependsOn: [IShortenedLinkLocalRepository],
    );
  }
}
