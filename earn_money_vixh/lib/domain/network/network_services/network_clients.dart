import 'dart:io';
import 'package:flutter_application_1/domain/network/exceptions/exceptions.dart';
import 'package:dio/dio.dart';
import 'package:flutter_application_1/domain/network/network_services/base_api_services.dart';

class NetworkClients extends BaseApiServices {
  Dio dio = Dio();
  @override
  Future<dynamic> callGetApi({ 
    required String url,
  }) async {
    dynamic responseData;

    try {
      Response response = await dio
          .get(url)
          .timeout(Duration(seconds: 10));
      responseData = retrunResponse(response);
    } on TimeException {
      throw TimeException("Request Time out");
    } on SocketException {
      throw InternetException(
        "No Internet Connection",
      );
    } on DioException catch (e) {
      throw OtherException(e.toString());
    } on TypeError catch (e) {
      throw OtherException(e.toString());
    } catch (e) {
      throw OtherException(e.toString());
    }

    return responseData;
  }

  @override
  Future<dynamic> callPostApi({
    required String url,
    required data,
  }) {
    dynamic responseData;
    try {
      return retrunResponse(responseData);
    } on TimeException {
      throw TimeException("Request Time out");
    } on SocketException {
      throw InternetException(
        "No Internet Connection",
      );
    } catch (e) {
      throw OtherException(e.toString());
    }
  }
}

dynamic retrunResponse(Response response) {
  switch (response.statusCode) {
    case 200:
      return (response.data);
    case 400:
      return OtherException(
        "Error accured while communicating with server",
      );
    case 404:
      return OtherException("user unauthorised");
    default:
      return OtherException(
        "Something went wrong ${response.statusCode}",
      );
  }
}
