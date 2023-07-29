import 'package:wqty/core/exceptions/failure.dart';

class ServerException implements Exception {
  final ServerFailure serverFailure;

  const ServerException({required this.serverFailure});
}

class CashedException implements Exception {
  final CashedFailure cashedFailure;

  const CashedException({required this.cashedFailure});

}