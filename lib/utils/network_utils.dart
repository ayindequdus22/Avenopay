import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkUtils{

  static Future<void> initDataRequest({Function()? dbCallback, Function()? networkCallback}) async {
    if(dbCallback != null){
      dbCallback();
    }
    if (await isNetworkConnected() && networkCallback != null) {
      networkCallback();
    }
  }

  static Future<bool> isNetworkConnected() async{
    var connectivityResult =  await Connectivity().checkConnectivity();
    return ((connectivityResult.contains(ConnectivityResult.wifi) || connectivityResult.contains(ConnectivityResult.mobile))) ? true : false;
  }

}