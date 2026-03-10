import 'package:dartz/dartz.dart';
import 'package:nubank_challenge/src/config/failure/failure_model.dart';
import 'package:nubank_challenge/src/config/types/types_definition.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';
import 'package:nubank_challenge/src/repositories/local/shortened_link/shortened_link_local_repository_interface.dart';
import 'package:sqflite/sqflite.dart';

class ShortenedLinkLocalRepository implements IShortenedLinkLocalRepository {
  @override
  Database dataBase;

  ShortenedLinkLocalRepository({required this.dataBase});

  @override
  AsyncResult<List<ShortenLinkModel>> getShortenedLinks() async {
    try {
      final List<Map<String, dynamic>> maps = await dataBase.query('shortened');

      final links = maps.map((e) => ShortenLinkModel.fromJson(e)).toList();
      return Right(links);
    } catch (e) {
      return Left(FailureModel(message: e.toString()));
    }
  }

  @override
  AsyncResult<ShortenLinkModel> saveShortenedLink(ShortenLinkModel link) async {
    try {
      await dataBase.insert(
        'shortened',
        link.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return Right(link);
    } catch (e) {
      return Left(FailureModel(message: e.toString()));
    }
  }
}
