import 'package:connectivity_plus/connectivity_plus.dart';

extension ConnectivityExtensions on Connectivity{
  Future<bool> isConnected() async {
    List<ConnectivityResult> connectivityResult = await checkConnectivity();
    return connectivityResult.contains(ConnectivityResult.wifi) ||
        connectivityResult.contains(ConnectivityResult.mobile);
  }
}