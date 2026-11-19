import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../model/get_cities_model.dart';
import '../model/get_regions_model.dart';
import '../services/api_services/api_endpoints.dart';
import '../services/api_services/api_services.dart';

class ExploreController extends GetxController{

  @override
  void onInit() {
    super.onInit();
    getCities(1, 4);
    getRegions();
  }
  RxBool isLoading = false.obs;
  Meta searchedMetaData = Meta();
  Meta filterMetaData = Meta();
  Rx<TextEditingController> searchController = TextEditingController().obs;
  GetCitiesModel responseModel = GetCitiesModel();
  RxList<Cities> listOfCities = <Cities>[].obs;
  RxList<Region> listOfRegions = <Region>[
    Region(name: "All", isSelected: true),
  ].obs;
  RxList<Cities> listOfSearchCities = <Cities>[].obs;
  RxList<Cities> listOfFilteredCities = <Cities>[].obs;
  RxString selectedRegion = "All".obs;
  // get cities from api with pagination
  getCities(int page, int limit,) async {
    try {
      // API hit hone par loading show hogi
      isLoading.value = true;
      var responseFromApi = await ApiServices().getMethod(
          ApiEndpoints.getCitiesUrl(page, limit),
      );
      responseModel = getCitiesModelFromJson(responseFromApi);
      // listOfCities = responseModel.data??[];
      for(var element in responseModel.data!){
        listOfCities.add(element);
      }
      print("Response Model--> ${responseModel.data?.length}");
      isLoading.value = false;
      print("Response From API"+ responseFromApi.toString());
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());



    }
  }

  getSearchCities(String searchText) async {
    try {
      // API hit hone par loading show hogi
      isLoading.value = true;
      var responseFromApi = await ApiServices().getMethod(
        ApiEndpoints.searchCitiesUrl(searchText),
      );
      GetCitiesModel respVar = getCitiesModelFromJson(responseFromApi);
      // responseModel = getCitiesModelFromJson(responseFromApi);
      // listOfCities = responseModel.data??[];
      listOfSearchCities.clear();
      for(var element in respVar.data!){
        listOfSearchCities.add(element);
      }
      print("Search Cities--> ${listOfSearchCities.length}");
      isLoading.value = false;
      print("Response From API"+ responseFromApi.toString());
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());



    }
  }

  getRegions() async {
    try {
      isLoading.value = true;
      var responseFromApi = await ApiServices().getMethod(
        ApiEndpoints.regionsUrl,
      );
      GetRegionsModel responseVar = getRegionsFromJson(responseFromApi);
      responseVar.data!.forEach(((element) => listOfRegions.add(element)));
      // GetCitiesModel respVar = getCitiesModelFromJson(responseFromApi);
      // searchedMetaData = respVar.meta!;
      // listOfSearchCities.clear();
      // for(var element in respVar.data!){
      //   listOfSearchCities.add(element);
      // }
      print("Search Cities--> ${listOfSearchCities.length}");
      isLoading.value = false;
      print("Response From API"+ responseFromApi.toString());
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }

  }

  getFilteredCities(String filterText) async {
    try {
      isLoading.value = true;
      var responseFromApi = await ApiServices().getMethod(
        ApiEndpoints.getFilteredCitiesUrl(selectedRegion.value),
      );
      GetCitiesModel respVar = getCitiesModelFromJson(responseFromApi);
      filterMetaData = respVar.meta!;
      listOfFilteredCities.clear();
      for(var element in respVar.data!){
        listOfFilteredCities.add(element);
      }
      print("Search Cities--> ${listOfFilteredCities.length}");
      isLoading.value = false;
      print("Response From API" + responseFromApi.toString());
    } catch (e) {
      isLoading.value = false;
    }
  }

  // Resets the region selection so the search results are shown
  resetRegionSelection() {
    // "All" is the value the screen checks to choose the search list
    selectedRegion.value = "All";

    // Un-highlight every chip, then highlight "All" again
    for (var region in listOfRegions) {
      region.isSelected = region.name == "All";
    }
    // refresh() tells the Obx to rebuild the chips
    listOfRegions.refresh();
  }
}
