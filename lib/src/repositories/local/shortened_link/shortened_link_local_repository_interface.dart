import 'package:nubank_challenge/src/config/types/types_definition.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';
import 'package:sqflite/sqlite_api.dart';

abstract class IShortenedLinkLocalRepository {
  late final Database dataBase;
  AsyncResult<ShortenLinkModel> saveShortenedLink(ShortenLinkModel link);
  AsyncResult<List<ShortenLinkModel>> getShortenedLinks();
}
