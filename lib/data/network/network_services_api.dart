import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:task/data/exception/app_exception.dart';
import 'package:task/data/network/base_api_services.dart';
import 'package:http/http.dart' as http;

class NetworkServicesApi implements BaseApiServices {
  @override
  Future getApi(String url) async {
    dynamic jsonResponse;

    try {
      final res =
          await http.get(Uri.parse(url)).timeout(const Duration(seconds: 50));
      jsonResponse = returnResponse(res);
    } on SocketException {
      throw NoInternetException('No Internet connection');
    } on TimeoutException {
      throw FetchDataException('Request timed out');
    }
    print(jsonResponse);
    return jsonResponse;
  }

  @override
  Future postApi(String url, var data) async {
    dynamic jsonResponse;

    try {
      final res = await http
          .post(Uri.parse(url), body: data)
          .timeout(const Duration(seconds: 10));

      jsonResponse = returnResponse(res);
    } on SocketException {
      throw NoInternetException('No Internet connection');
    } on TimeoutException {
      throw FetchDataException('Request timed out');
    }
    print(jsonResponse);
    return jsonResponse;
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic jsonRes = jsonDecode(response.body);
        // print(jsonRes);
        return jsonRes;
      case 400:
        dynamic jsonResponseError = jsonDecode(response.body);
        return jsonResponseError;
      case 500:
        throw FetchDataException('error with server${response.statusCode}');
      default:
        throw UnauthorisedException();
    }
  }
}
