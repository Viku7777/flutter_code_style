import 'package:flutter_application_1/domain/controller/auth_controller.dart';
import 'package:flutter_application_1/domain/network/network_services/app_urls.dart';
import 'package:flutter_application_1/domain/network/network_services/network_clients.dart';
import 'package:flutter_application_1/utils/app_const/app_const.dart';
import 'package:flutter_application_1/utils/style_sheet/colors.dart';
import 'package:flutter_application_1/utils/style_sheet/shapes.dart';
import 'package:flutter_application_1/utils/style_sheet/style_sheet.dart';
import 'package:get_it/get_it.dart';

// first init our get locators 

final getlocators=GetIt.instance;

// after then setup

void setupLocators(){
getlocators.registerLazySingleton<AuthController>(()=>AuthController());
getlocators.registerLazySingleton<StyleManager>(()=>StyleManager());
getlocators.registerLazySingleton<ShapeManager>(()=>ShapeManager());
getlocators.registerLazySingleton<SFColors>(()=>SFColors());
getlocators.registerLazySingleton<AppConst>(()=>AppConst());


// api locators
getlocators.registerLazySingleton<NetworkClients>(()=>NetworkClients());
getlocators.registerLazySingleton<AppUrls>(()=>AppUrls());


}
