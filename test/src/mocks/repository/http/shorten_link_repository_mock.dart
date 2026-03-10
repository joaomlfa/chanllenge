import 'package:dartz/dartz.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nubank_challenge/src/config/types/types_definition.dart';
import 'package:nubank_challenge/src/model/received_url/received_url_model.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';
import 'package:nubank_challenge/src/repositories/http/shorten_link/shorten_link_repository_interface.dart';

class ShortenLinkRepositoryMock extends Mock implements IShortenLinkRepository {
  @override
  AsyncResult<ReceivedUrlModel> retrieveLink(String id) {
    return Future.value(
      Right(ReceivedUrlModel(url: Uri.parse('https://example.com/$id'))),
    );
  }

  @override
  AsyncResult<ShortenLinkModel> shortenLink(String originalUrl) async {
    return Future.value(
      Right(
        ShortenLinkModel(
          alias: 'abc123',
          shortenedUrl: Uri.parse('https://short.ly/abc123'),
          originalUrl: Uri.parse(originalUrl),
        ),
      ),
    );
  }
}
