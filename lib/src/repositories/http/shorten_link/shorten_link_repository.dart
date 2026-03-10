import 'package:dartz/dartz.dart';
import 'package:nubank_challenge/generated/l10n.dart';
import 'package:nubank_challenge/src/config/exception/http_client_base_exception.dart';
import 'package:nubank_challenge/src/config/failure/failure_model.dart';
import 'package:nubank_challenge/src/config/http/http_client_base.dart';
import 'package:nubank_challenge/src/config/types/types_definition.dart';
import 'package:nubank_challenge/src/repositories/http/shorten_link/shorten_link_repository_interface.dart';
import 'package:nubank_challenge/src/helper/http/endpoints.helper.dart';
import 'package:nubank_challenge/src/model/received_url/received_url_model.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';

class ShortenLinkRepository implements IShortenLinkRepository {
  ShortenLinkRepository({required this.http, required this.translations});

  @override
  HttpClientBase http;

  @override
  S translations;

  @override
  AsyncResult<ReceivedUrlModel> retrieveLink(String id) async {
    try {
      final response = await http.get(EndpointsHelper.retrieveLinkEndpoint(id));

      if (response.statusCode != 200) {
        return Left(
          FailureModel(
            message: translations.serverError,
            errorServerMessage: 'Status code: ${response.statusCode}',
          ),
        );
      }
      final model = ReceivedUrlModel.fromJson(response.data);
      return Right(model);
    } on HttpClientBaseException catch (e) {
      return Left(e.toModel());
    } on TypeError catch (e) {
      return Left(
        FailureModel(
          message: translations.serverError,
          errorServerMessage: e.toString(),
        ),
      );
    }
  }

  @override
  AsyncResult<ShortenLinkModel> shortenLink(String originalUrl) async {
    try {
      final response = await http.post(
        EndpointsHelper.shortenLinkEndpoint,
        data: {'url': originalUrl},
      );

      if (response.statusCode != 200) {
        return Left(
          FailureModel(
            message: translations.serverError,
            errorServerMessage: 'Status code: ${response.statusCode}',
          ),
        );
      }
      final model = ShortenLinkModel.fromApiResponse(response.data);
      return Right(model);
    } on HttpClientBaseException catch (e) {
      return Left(e.toModel());
    } on TypeError catch (e) {
      return Left(
        FailureModel(
          message: translations.serverError,
          errorServerMessage: e.toString(),
        ),
      );
    }
  }
}
