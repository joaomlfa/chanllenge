import 'package:nubank_challenge/src/config/types/types_definition.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';
import 'package:nubank_challenge/src/repositories/local/shortened_link/shortened_link_local_repository_interface.dart';

abstract class IShortenedLinkLocalService {
  late final IShortenedLinkLocalRepository repository;
  AsyncResult<ShortenLinkModel> saveShortenedLink(ShortenLinkModel link);
  AsyncResult<List<ShortenLinkModel>> getShortenedLinks();
}
