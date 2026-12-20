import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vehicles_app/helpers/api_helper.dart';

part 'api_provider.g.dart';

@Riverpod(keepAlive: true)
ApiHelper apiHelper(Ref ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return ApiHelper(
    client: client,
    isOnline: () async => !(await Connectivity().checkConnectivity()).contains(
      ConnectivityResult.none,
    ),
  );
}
