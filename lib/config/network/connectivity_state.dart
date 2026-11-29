sealed class ConnectivityState {
  const ConnectivityState();
}

class ConnectivityUnknown extends ConnectivityState {
  const ConnectivityUnknown();
}

class ConnectivityOnline extends ConnectivityState {
  const ConnectivityOnline();
}

class ConnectivityOffline extends ConnectivityState {
  const ConnectivityOffline();
}