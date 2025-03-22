import 'package:retrofit/retrofit.dart';
import 'env/env.dart';
import "package:dio/dio.dart";
part 'api_client.g.dart';

@RestApi(baseUrl: Env.REMOTE_BASEURL)
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

}
