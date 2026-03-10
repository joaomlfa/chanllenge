import 'package:dartz/dartz.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nubank_challenge/src/config/types/types_definition.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';
import 'package:nubank_challenge/src/repositories/local/shortened_link/shortened_link_local_repository_interface.dart';

class ShortenLinkLocalRepositoryMock extends Mock
    implements IShortenedLinkLocalRepository {
  @override
  AsyncResult<List<ShortenLinkModel>> getShortenedLinks() async {
    return Future.value(
      Right([
        ShortenLinkModel(
          alias: 'abc123',
          shortenedUrl: Uri.parse('https://short.ly/abc123'),
          originalUrl: Uri.parse('https://example.com/original'),
        ),
        ShortenLinkModel(
          alias: 'def456',
          shortenedUrl: Uri.parse('https://short.ly/def456'),
          originalUrl: Uri.parse('https://example.com/another'),
        ),
      ]),
    );
  }

  @override
  AsyncResult<ShortenLinkModel> saveShortenedLink(ShortenLinkModel link) async {
    return Future.value(Right(link));
  }
}
