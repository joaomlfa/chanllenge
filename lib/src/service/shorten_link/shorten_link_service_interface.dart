import 'package:nubank_challenge/src/config/types/types_definition.dart';
import 'package:nubank_challenge/src/repositories/http/shorten_link/shorten_link_repository_interface.dart';
import 'package:nubank_challenge/src/model/received_url/received_url_model.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';

abstract class IShortenLinkService {
  late final IShortenLinkRepository repository;
  AsyncResult<ShortenLinkModel> shortenLink(String originalUrl);
  AsyncResult<ReceivedUrlModel> retrieveLink(String id);
}
