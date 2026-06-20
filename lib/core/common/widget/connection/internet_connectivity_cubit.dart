import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jecpoapp/core/utils/app_snackbar.dart';

enum ConnectionStatus { connected, disconnected }


class ConnectionCubit extends Cubit<ConnectionStatus> {
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  bool _isInitialConnection = true;

  ConnectionCubit() : super(ConnectionStatus.connected) {
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen((result) {
      if (_isInitialConnection) {
        _isInitialConnection = false;
        return; // Skip the initial status update
      }
      if (result.contains(ConnectivityResult.none)) {
        AppSnackBar.showToast("No internet connection", isError: true);
      } else {
        AppSnackBar.showToast("Internet connection restored");
      }
      emit(result.contains(ConnectivityResult.none)
          ? ConnectionStatus.disconnected
          : ConnectionStatus.connected);
    });
  }

  @override
  Future<void> close() {
    _connectivitySubscription.cancel();
    return super.close();
  }
}

class ConnectivityService {
  ConnectivityService._privateConstructor();

  static final ConnectivityService _instance =
      ConnectivityService._privateConstructor();

  factory ConnectivityService() => _instance;

  final Connectivity _connectivity = Connectivity();

  Future<bool> get isConnected async {
    var result = await _connectivity.checkConnectivity();
    bool isConnected = !result.contains(ConnectivityResult.none);
    if (isConnected == false) {
      AppSnackBar.showToast("No internet connection", isError: true);
    }
    return isConnected;
  }
}
