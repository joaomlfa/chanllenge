import 'package:dartz/dartz.dart';
import 'package:nubank_challenge/src/config/failure/failure_model.dart';

typedef Result<T> = Either<FailureModel, T>;
typedef AsyncResult<T> = Future<Either<FailureModel, T>>;
