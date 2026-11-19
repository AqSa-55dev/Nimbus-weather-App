import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../../controller/explore_controller.dart';
import '../../../../utils/app_assets.dart';
import '../../../../utils/app_colors.dart';
import '../../../components/custom_text_field.dart';
import 'city_detail_screen.dart';


class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  static const List<String> regions = [
    'All',
    'Asia',
    'Europe',
    'Africa',
    'North America',
    'South America',
    'Oceania',
  ];

  static const List<Map<String, dynamic>> cities = [
    {
      'city': 'Auckland',
      'country': 'New Zealand',
      'region': 'Oceania',
      'temperature': '15°',
      'icon': 'rain',
    },
    {
      'city': 'Bangkok',
      'country': 'Thailand',
      'region': 'Asia',
      'temperature': '33°',
      'icon': 'sun',
    },
    {
      'city': 'Buenos Aires',
      'country': 'Argentina',
      'region': 'South America',
      'temperature': '19°',
      'icon': 'sun',
    },
    {
      'city': 'Cairo',
      'country': 'Egypt',
      'region': 'Africa',
      'temperature': '27°',
      'icon': 'sun',
    },
  ];

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final exploreController = Get.put(ExploreController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FF),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Good evening',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF7183A7),
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          'Demo Student',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF102344),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Color(0xFF326BFF),
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      'DS',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Search bar

              CustomTextField(
                hintText: 'Search',
                prefixIcon: Icons.search,
                showBorder: true,
                isNumberInput: false,
                textFieldController: exploreController.searchController.value,
                onPrefixTap: () {
                  // Switch back to the search list and reset the chip highlight
                  exploreController.resetRegionSelection();

                  // Then fetch the cities that match the typed text
                  exploreController.getSearchCities(
                      exploreController.searchController.value.text);
                },
                onChanged: (str) {
                  // Typing a new search should also leave the region view
                  exploreController.resetRegionSelection();
                  exploreController.getSearchCities(str);
                },
              ),

              const SizedBox(height: 16),

              // Region filters
              Obx(() {
                return exploreController.isLoading.value?SizedBox():SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: exploreController.listOfRegions.map((region) {
                      final bool selected = region.isSelected;
                      return InkWell(
                        onTap: () {
                          for (var element in exploreController.listOfRegions){
                            element.isSelected = false;
                          }
                          region.isSelected = true;
                          exploreController.listOfRegions.refresh();
                          exploreController.selectedRegion.value = region.name ?? "";
                          exploreController.getFilteredCities(region.name ?? "");
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 11,
                          ),

                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.blueColor
                                : Colors.white,

                            borderRadius: BorderRadius.circular(25),

                            border: Border.all(
                              color: selected
                                  ? AppColors.blueColor
                                  : const Color(0xFFDCE5F8),
                            ),
                          ),

                          child: Text(
                            region.name ?? "",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF61769A),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                );
              }),

              const SizedBox(height: 18),

              // Cities heading
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Cities',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF102344),
                    ),
                  ),

                  Obx(() {
                    // Count the list that is actually on screen
                    int count = exploreController.selectedRegion.value != "All"
                        ? exploreController.listOfFilteredCities.length
                        : exploreController.searchController.value.text.isEmpty
                        ? exploreController.listOfCities.length
                        : exploreController.listOfSearchCities.length;
                    return Text(
                      '$count results',
                      style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                    );
                  }),
                ],
              ),

              const SizedBox(height: 14),

              // City ListView.builder
              Obx(() {
                return exploreController.isLoading.value
                    ? Center(child: CircularProgressIndicator())
                    : exploreController.selectedRegion.value == "All"
                    ? exploreController.searchController.value.text.isEmpty
                    ? Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,

                    itemCount: (exploreController.responseModel.meta?.hasNext ??
                        false)
                        ? exploreController.listOfCities.length + 1
                        : exploreController.listOfCities.length,

                    itemBuilder: (context, index) {
                      int pageNumber = exploreController.responseModel.meta!
                          .page ?? 0;
                      int totalPages = exploreController.responseModel.meta!
                          .totalPages ?? 0;
                      int nextPage = pageNumber + 1;
                      // Load more section
                      if (index == exploreController.listOfCities.length &&
                          (exploreController.responseModel.meta!.hasNext ??
                              false)) {
                        return InkWell(
                          onTap: () {
                            exploreController.getCities(nextPage, 4);
                          },
                          child: Container(
                            height: 48,
                            margin: const EdgeInsets.only(top: 2),

                            decoration: BoxDecoration(
                              color: const Color(0xFFE2EBFF),
                              borderRadius: BorderRadius.circular(16),
                            ),

                            alignment: Alignment.center,

                            child: Text(
                              'Load more · page ${pageNumber} of ${totalPages}',
                              style: const TextStyle(
                                color: Color(0xFF326BFF),
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      }

                      final city = exploreController.listOfCities[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          // Open the detail screen and pass the city id
                          onTap: () => Get.to(
                                () => const CityDetailScreen(),
                            arguments: city.id,
                          ),
                          child: _buildCityCard(
                            city: city.name ?? "",
                            country: city.country ?? "",
                            region: city.region ?? "",
                            temperature: city.weather!.temperatureC.toString(),
                            icon: city.weather!.condition!.icon ?? "",
                          ),
                        ),
                      );
                    },
                  ),
                )
                    : Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,

                    itemCount: (exploreController.filterMetaData?.hasNext ??
                        false)
                        ? exploreController.listOfSearchCities.length + 1
                        : exploreController.listOfSearchCities.length,

                    itemBuilder: (context, index) {
                      int pageNumber = exploreController
                          .responseModel
                          .meta!
                          .page ??
                          0;
                      int totalPages = exploreController
                          .responseModel
                          .meta!
                          .totalPages??
                          0;
                      int nextPage = pageNumber + 1;
                      // Load more section
                      if (index ==
                          exploreController.listOfSearchCities.length &&
                          (exploreController.searchedMetaData.hasNext ??
                              false)) {
                        return InkWell(
                          onTap: () {
                            exploreController.getSearchCities(
                                exploreController.searchController.value.text);
                          },
                          child: Container(
                            height: 48,
                            margin: const EdgeInsets.only(top: 2),

                            decoration: BoxDecoration(
                              color: const Color(0xFFE2EBFF),
                              borderRadius: BorderRadius.circular(16),
                            ),

                            alignment: Alignment.center,

                            child: Text(
                              'Load more · page ${pageNumber} of ${totalPages}',
                              style: const TextStyle(
                                color: Color(0xFF326BFF),
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      }

                      final city = exploreController.listOfSearchCities[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          // Open the detail screen and pass the city id
                          onTap: () => Get.to(
                                () => const CityDetailScreen(),
                            arguments: city.id,
                          ),
                          child: _buildCityCard(
                            city: city.name ?? "",
                            country: city.country ?? "",
                            region: city.region ?? "",
                            temperature: city.weather!.temperatureC.toString(),
                            icon: city.weather!.condition!.icon ?? "",
                          ),
                        ),
                      );
                    },
                  ),
                )
                    :Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,

                    itemCount: (exploreController.filterMetaData.hasNext ??
                        false)
                        ? exploreController.listOfFilteredCities.length + 1
                        : exploreController.listOfFilteredCities.length,

                    itemBuilder: (context, index) {
                      int pageNumber = exploreController
                          .filterMetaData
                          .page ??
                          0;
                      int totalPages = exploreController
                          .filterMetaData
                          .totalPages ?? 0;
                      int nextPage = pageNumber + 1;
                      // Load more section
                      if (index ==
                          exploreController.listOfFilteredCities.length &&
                          (exploreController.filterMetaData.hasNext ??
                              false)) {
                        return InkWell(
                          onTap: () {
                            exploreController.getFilteredCities(
                                exploreController.searchController.value.text);
                          },
                          child: Container(
                            height: 48,
                            margin: const EdgeInsets.only(top: 2),

                            decoration: BoxDecoration(
                              color: const Color(0xFFE2EBFF),
                              borderRadius: BorderRadius.circular(16),
                            ),

                            alignment: Alignment.center,

                            child: Text(
                              'Load more · page ${pageNumber} of ${totalPages}',
                              style: const TextStyle(
                                color: Color(0xFF326BFF),
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      }

                      final city = exploreController.listOfFilteredCities[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          // Open the detail screen and pass the city id
                          onTap: () => Get.to(
                                () => const CityDetailScreen(),
                            arguments: city.id,
                          ),
                          child: _buildCityCard(
                            city: city.name ?? "",
                            country: city.country ?? "",
                            region: city.region ?? "",
                            temperature: city.weather!.temperatureC.toString(),
                            icon: city.weather!.condition!.icon ?? "",
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      ),

      // Bottom navigation bar
    );
  }

  // City card
  Widget _buildCityCard({
    required String city,
    required String country,
    required String region,
    required String temperature,
    required String icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        children: [
          // Weather icon
          Container(
            width: 52,
            height: 52,

            alignment: Alignment.center,

            decoration: BoxDecoration(
              color: icon == 'rain'
                  ? const Color(0xFFE5EDFF)
                  : const Color(0xFFFFF2CC),

              borderRadius: BorderRadius.circular(14),
            ),

            child: icon == 'rain'
                ? SvgPicture.asset(AppAssets.rainIcon, width: 30, height: 30)
                : Icon(
              icon == 'sun'
                  ? Icons.wb_sunny_outlined
                  : Icons.cloud_outlined,
              size: 30,
              color: const Color(0xFFFFB800),
            ),
          ),

          const SizedBox(width: 14),

          // City information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  city,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.navyBlue,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  '$country · $region',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.greyColor,
                  ),
                ),
              ],
            ),
          ),

          // Temperature
          Text(
            temperature,
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppColors.navyBlue,
            ),
          ),
        ],
      ),
    );
  }
}