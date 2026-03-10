import 'package:nubank_challenge/generated/l10n.dart';
import 'package:nubank_challenge/src/config/http/http_client_base.dart';
import 'package:nubank_challenge/src/config/types/types_definition.dart';
import 'package:nubank_challenge/src/model/received_url/received_url_model.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';

abstract class IShortenLinkRepository {
  late final HttpClientBase http;
  late final S translations;
  AsyncResult<ShortenLinkModel> shortenLink(String originalUrl);
  AsyncResult<ReceivedUrlModel> retrieveLink(String id);
}
