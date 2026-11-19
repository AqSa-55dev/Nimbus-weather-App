import 'package:get/get.dart';

import '../model/get_city_detail_model.dart';
import '../model/get_city_forecast_model.dart';
import '../model/get_city_places_model.dart';
import '../model/get_city_weather_model.dart';
import '../services/api_services/api_endpoints.dart';
import '../services/api_services/api_services.dart';
import 'favorites_controller.dart';

class CityDetailController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    String cityId = Get.arguments as String? ?? "";
    print("Detail cityId--> $cityId");

    getCityDetail(cityId);
    getCityWeather(cityId);
    getCityForecast(cityId, 5);
    getCityPlaces(cityId);
  }
  RxBool isFavorite = false.obs;
  RxBool isLoading = false.obs;
  RxBool isSaving = false.obs;
  Rx<CityDetail?> cityDetail = Rx<CityDetail?>(null);
  Rx<CityWeather?> cityWeather = Rx<CityWeather?>(null);
  RxList<CityForecast> listOfForecast = <CityForecast>[].obs;
  RxList<CityPlaces> listOfPlaces = <CityPlaces>[].obs;

  getCityDetail(String cityId) async {
    try {
      isLoading.value = true;
      var responseFromApi = await ApiServices().getMethod(
        ApiEndpoints.cityDetailUrl(cityId),
      );
      GetCityDetailModel respVar = getCityDetailModelFromJson(responseFromApi);
      cityDetail.value = respVar.data;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  // GET  weather
  getCityWeather(String cityId) async {
    try {
      isLoading.value = true;
      var responseFromApi = await ApiServices().getMethod(
        ApiEndpoints.cityWeatherUrl(cityId),
      );
      GetCityWeatherModel respVar = getCityWeatherModelFromJson(responseFromApi);
      cityWeather.value = respVar.data;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  // GET forecast
  getCityForecast(String cityId, int days) async {
    try {
      isLoading.value = true;
      var responseFromApi = await ApiServices().getMethod(
        ApiEndpoints.cityForecastUrl(cityId, days),
      );
      GetCityForecastModel respVar = getCityForecastModelFromJson(responseFromApi);
      listOfForecast.clear();
      for (var element in respVar.data ?? []) {
        listOfForecast.add(element);
      }
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  // GET places
  getCityPlaces(String cityId) async {
    try {
      isLoading.value = true;
      var responseFromApi = await ApiServices().getMethod(
        ApiEndpoints.cityPlacesUrl(cityId),
      );
      GetCityPlacesModel respVar = getCityPlacesModelFromJson(responseFromApi);
      listOfPlaces.clear();
      for (var element in respVar.data ?? []) {
        listOfPlaces.add(element);
      }
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }
  // POST /favorites with the current city id and an optional note
  Future<void> addToFav(String note) async {
    // Use the id loaded from GET /cities/{id}
    final cityId = cityDetail.value?.id;
    if (cityId == null) {
      Get.snackbar("Error", "City is still loading");
      return;
    }

    try {
      isSaving.value = true;

      // Uses the saved token, which the favorites endpoint requires
      await ApiServices().postMethodWithToken(
        ApiEndpoints.favEndpoints,
        {
          'cityId': cityId,
          'note': note,
        },
      );

      // Mark the heart as filled
      isFavorite.value = true;

      // Refresh the Favorites list if its controller is already in memory
      if (Get.isRegistered<FavoritesController>()) {
        Get.find<FavoritesController>().fetchFavorites();
      }

      Get.snackbar("Success", "Added to favorites");
    } catch (e) {
      Get.snackbar("Error", e.toString().replaceFirst('Exception: ', ''));
    } finally {
      isSaving.value = false;
    }
  }
}
