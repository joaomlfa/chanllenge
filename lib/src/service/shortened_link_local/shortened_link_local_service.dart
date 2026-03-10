import 'package:nubank_challenge/src/config/types/types_definition.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';
import 'package:nubank_challenge/src/repositories/local/shortened_link/shortened_link_local_repository_interface.dart';
import 'package:nubank_challenge/src/service/shortened_link_local/shortened_link_local_service_interface.dart';

class ShortenedLinkLocalService implements IShortenedLinkLocalService {
  ShortenedLinkLocalService({required this.repository});
  @override
  IShortenedLinkLocalRepository repository;

  @override
  AsyncResult<List<ShortenLinkModel>> getShortenedLinks() async {
    return await repository.getShortenedLinks();
  }

  @override
  AsyncResult<ShortenLinkModel> saveShortenedLink(ShortenLinkModel link) async {
    return await repository.saveShortenedLink(link);
  }
}
