import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get_storage/get_storage.dart';
import 'package:nimbus_weather_app/services/api_services/api_endpoints.dart';
import 'package:nimbus_weather_app/services/api_services/api_services.dart';

import '../services/local_storage/local_storage.dart';
import '../services/local_storage/local_storage_keys.dart';
import '../view/screens/main_screens/bottom_nav_home.dart';

class AuthController extends GetxController {
  static String? validateEmail(String value) =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim())
          ?null
          :'Enter a valid email address';
  // static String? validatePassword(String? value) =>
  //     value != null && !value.contains('@')
  //         ? 'Invalid password'
  //         : null;
  // by default loading is false
  // RxBool/.obs is for making it observable variable
  RxBool isLoading = false.obs;
  RxBool isRegisterLoading = false.obs;
  login(String email, String password) async {
    // changing bool to RxBool that's why we use .value
    // jaisy api hit hogi ye loading show hoga
    try {
      isLoading.value = true;
      var responseFromApi = await ApiServices().postMethod(
          ApiEndpoints.loginUrl,
          {
            "email": email,
            "password": password,
          }
      );
      String extractedAccessToken = jsonDecode(responseFromApi)['token'];
      // GetStorage().write(LocalStorageKeys.accessToken, extractedAccessToken);

      LocalStorage.saveData(key: LocalStorageKeys.accessToken, dataToSave: extractedAccessToken);
      print("Read back--> ${LocalStorage.getData(key: LocalStorageKeys.accessToken)}");
      print("Extracted access Token---> $extractedAccessToken");
      Get.snackbar("Success", "User Logged in successfully!");
      Get.offAll(() => BottomNavHome());
      // after api hit loading hide hoga
      isLoading.value = false;
      print("Response from Api" + responseFromApi.toString());
    } catch(e){
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  signup(String name, String email, String password) async {
    try {
      // API hit hone par loading show hogi
      isRegisterLoading.value = true;

      var responseFromApi = await ApiServices().postMethod(
        ApiEndpoints.signupUrl,
          {
            "name": name,
            "email": email,
            "password": password,
          }
      );

      Get.snackbar("Success", "User Signed up successfully!");
      Get.offAll(() => BottomNavHome());


      isRegisterLoading.value = false;

      print("Response from Api: ${responseFromApi.toString()}");

    } catch (e) {
      Get.snackbar("Error", e.toString());

      isRegisterLoading.value = false;

    }
  }
}