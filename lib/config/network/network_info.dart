import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

abstract class NetworkInfo {
  /// One-off check, useful before an important request.
  Future<bool> get isConnected;

  /// Emits true/false whenever real internet access changes.
  Stream<bool> get onStatusChange;
}

@LazySingleton(as: NetworkInfo)
class NetworkInfoImpl implements NetworkInfo {
  NetworkInfoImpl(this._connection);
  final InternetConnection _connection;

  @override
  Future<bool> get isConnected => _connection.hasInternetAccess;

  @override
  Stream<bool> get onStatusChange => _connection.onStatusChange
      .map((status) => status == InternetStatus.connected);
}
