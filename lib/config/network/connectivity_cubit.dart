import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'connectivity_state.dart';
import 'network_info.dart';

@lazySingleton
class ConnectivityCubit extends Cubit<ConnectivityState> {
  ConnectivityCubit(this._networkInfo) : super(const ConnectivityUnknown()) {
    _init();
  }

  final NetworkInfo _networkInfo;
  StreamSubscription<bool>? _subscription;

  Future<void> _init() async {
    _emitStatus(await _networkInfo.isConnected);
    _subscription = _networkInfo.onStatusChange.listen(_emitStatus);
  }

  void _emitStatus(bool connected) {
    if (isClosed) return;
    emit(connected ? const ConnectivityOnline() : const ConnectivityOffline());
  }

  /// Manual retry, e.g. from a "Try again" button on an offline screen.
  Future<void> recheck() async => _emitStatus(await _networkInfo.isConnected);

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}