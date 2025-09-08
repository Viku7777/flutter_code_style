import 'dart:developer';
import 'package:flutter_application_1/domain/network/exceptions/exceptions.dart';
import 'package:flutter_application_1/domain/network/network_services/app_urls.dart';
import 'package:flutter_application_1/domain/network/network_services/network_clients.dart';
import 'package:flutter_application_1/locator.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  bool loading = false;
  NetworkClients networkClients =
      getlocators.get<NetworkClients>();
  AppUrls urls = getlocators.get<AppUrls>();
  updateloading(bool status) {
    loading = status;
    update();
  }

  Future<void> login() async {
    try {
      updateloading(true);
      await Future.delayed(Duration(seconds: 3));
      updateloading(false);
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> getUserProfile() async {
    updateloading(true);
    try {
      var data = await networkClients.callGetApi(
        url: urls.getUserApi,
      );
      log(
        "data get ==> ${data["data"]["email"]}",
      );
    } catch (e) {
      var error = e as AppException;
      Get.snackbar("Error", error.message ?? "");
      log(e.toString(), name: "controller");
    } finally {
      updateloading(false);
    }
  }
}
