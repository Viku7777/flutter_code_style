import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/domain/controller/auth_controller.dart';
import 'package:flutter_application_1/locator.dart';
import 'package:flutter_application_1/utils/style_sheet/style_sheet.dart';
import 'package:get/get.dart';

class AuthHome extends StatefulWidget {
  const AuthHome({super.key});

  @override
  State<AuthHome> createState() =>
      _AuthHomeState();
}

class _AuthHomeState extends State<AuthHome> {
  AuthController authController = Get.put(
    getlocators.get<AuthController>(),
  );

  StyleManager styleManager =
      getlocators.get<StyleManager>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: GetBuilder(
        init: authController,
        builder: (controller) {
          return Center(
            child:
                controller.loading
                    ? CircularProgressIndicator()
                    : Column(
                      children: [
                        Text("login"),
                        ElevatedButton(
                          onPressed: () {
                            controller.login();
                          },
                          child: Text(
                            "Login",
                            style: TextStyle(
                              color:
                                  styleManager
                                      .COLORS
                                      .BORDER_GREY,
                            ),
                          ),
                        ),

                        ElevatedButton(
                          onPressed: () {
                            controller
                                .getUserProfile();
                          },
                          child: Text(
                            "Get User",
                            style: TextStyle(
                              color:
                                  styleManager
                                      .COLORS
                                      .BORDER_GREY,
                            ),
                          ),
                        ),
                      ],
                    ),
          );
        },
      ),
    );
  }
}
