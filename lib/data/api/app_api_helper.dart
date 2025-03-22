import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';
import '../../common/model/api_response_model.dart';
import 'api_client.dart';
import 'api_helper.dart';
import 'env/env.dart';

class AppApiHelper implements ApiHelper {
  final Dio dio;

  AppApiHelper(this.dio);

  ApiClient getBMMApiClient() {
    return ApiClient(dio, baseUrl: Env.REMOTE_BASEURL);
  }

  //  @override
  // Stream createArtisanProfile(String fullName, String email, String bio, String service, String country, String state, String city, String streetAddress, String profilePhoto, String profileBanner) {
  //   return getBMMApiClient().createArtisanProfile(fullName, email, bio, service, country, state, city, streetAddress, profilePhoto, profileBanner);
  // }
}
