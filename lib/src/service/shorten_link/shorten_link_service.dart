import 'package:nubank_challenge/src/config/types/types_definition.dart';
import 'package:nubank_challenge/src/repositories/http/shorten_link/shorten_link_repository_interface.dart';
import 'package:nubank_challenge/src/model/received_url/received_url_model.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';
import 'package:nubank_challenge/src/service/shorten_link/shorten_link_service_interface.dart';

class ShortenLinkService implements IShortenLinkService {
  ShortenLinkService({required this.repository});

  @override
  IShortenLinkRepository repository;

  @override
  AsyncResult<ReceivedUrlModel> retrieveLink(String id) async {
    return await repository.retrieveLink(id);
  }

  @override
  AsyncResult<ShortenLinkModel> shortenLink(String originalUrl) async {
    return await repository.shortenLink(originalUrl);
  }
}
