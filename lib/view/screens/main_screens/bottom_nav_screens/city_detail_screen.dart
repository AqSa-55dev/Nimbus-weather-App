import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../controller/city_detail_controller.dart';
import '../../../../utils/app_colors.dart';


class CityDetailScreen extends StatefulWidget {
  const CityDetailScreen({super.key});

  @override
  State<CityDetailScreen> createState() => _CityDetailScreenState();
}

class _CityDetailScreenState extends State<CityDetailScreen> {
  final detailController = Get.put(CityDetailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        // Obx rebuilds the whole screen when any API response arrives
        child: Obx(() {
          final detail = detailController.cityDetail.value;
          final weather = detailController.cityWeather.value;
          final forecast = detailController.listOfForecast;
          final places = detailController.listOfPlaces;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top row: back button and favorite button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _circleButton(Icons.arrow_back, () => Get.back()),
                    _circleButton(
                      detailController.isFavorite.value
                          ? Icons.favorite
                          : Icons.favorite_border,
                          () => detailController.addToFav(""), // empty note for now
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF4F7CFF), Color(0xFF326BFF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined,
                              size: 14, color: Colors.white70),
                          const SizedBox(width: 4),
                          Text(
                            '${detail?.country ?? ""} · ${detail?.region ?? ""}',
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      Text(
                        detail?.name ?? "",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${weather?.temperatureC?.round() ?? "--"}°',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 56,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            _weatherIcon(weather?.condition?.icon),
                            color: Colors.white,
                            size: 56,
                          ),
                        ],
                      ),

                      const SizedBox(height: 4),

                      Text(
                        '${weather?.condition?.label ?? ""} · Feels like ${weather?.feelsLikeC?.round() ?? "--"}°',
                        style: const TextStyle(color: Colors.white, fontSize: 13),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                Row(
                  children: [
                    _statCard(
                      Icons.water_drop_outlined,
                      'Humidity',
                      '${weather?.humidity ?? "--"}%',
                    ),
                    const SizedBox(width: 10),
                    _statCard(
                      Icons.air,
                      'Wind',
                      '${weather?.windKph?.round() ?? "--"} km/h',
                    ),
                    const SizedBox(width: 10),
                    _statCard(
                      Icons.wb_sunny_outlined,
                      'UV Index',
                      '${weather?.uvIndex ?? "--"}',
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '5-day forecast',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.navyBlue,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: forecast.map((day) {
                          return Column(
                            children: [
                              // Day name, for example "Tue"
                              Text(
                                day.weekday ?? "",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.greyColor,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Icon(
                                _weatherIcon(day.condition?.icon),
                                color: const Color(0xFFFFB800),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${day.highC?.round() ?? "--"}°',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.navyBlue,
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                // Things to do heading
                Text(
                  'Things to do',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.navyBlue,
                  ),
                ),

                const SizedBox(height: 12),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: places.length,
                  itemBuilder: (context, index) {
                    final place = places[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE5EDFF),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(_placeIcon(place.type),
                            color: AppColors.blueColor,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              place.name ?? "",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.navyBlue,
                              ),
                            ),
                          ),
                          Text(
                            place.type ?? "",
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.greyColor,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  // Round white button used at the top of the screen
  Widget _circleButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.navyBlue),
      ),
    );
  }

  // One stat card (humidity, wind, UV)
  Widget _statCard(IconData icon, String title, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 14, color: AppColors.blueColor),
                const SizedBox(width: 4),
                Text(
                  title,
                  style: TextStyle(fontSize: 11, color: AppColors.greyColor),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppColors.navyBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _weatherIcon(String? icon) {
    switch (icon) {
      case 'sun':
        return Icons.wb_sunny_outlined;
      case 'rain':
      case 'cloud-rain':
        return Icons.grain;
      case 'cloud':
        return Icons.cloud_outlined;
      default:
        return Icons.cloud_queue;
    }
  }

  IconData _placeIcon(String? type) {
    switch (type) {
      case 'museum':
        return Icons.account_balance_outlined;
      case 'landmark':
        return Icons.location_city_outlined;
      case 'shopping':
        return Icons.shopping_bag_outlined;
      case 'beach':
        return Icons.beach_access_outlined;
      case 'park':
        return Icons.park_outlined;
      case 'food':
        return Icons.restaurant_outlined;
      default:
        return Icons.place_outlined;
    }
  }
}