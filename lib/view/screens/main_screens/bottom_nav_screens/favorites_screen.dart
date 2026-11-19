import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../controller/bottom_nav_controller.dart';
import '../../../../controller/favorites_controller.dart';
import '../../../../model/get_favorites_model.dart';
import '../../../../utils/app_assets.dart';
import '../../../../utils/app_colors.dart';



class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late final FavoritesController favoritesController;

  static const Color _background = Color(0xFFF3F6FD);
  static const Color _mutedText = Color(0xFF8492AD);

  @override
  void initState() {
    super.initState();

    favoritesController = Get.put(FavoritesController());

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() => _buildHeader(favoritesController.favorites.length)),

              const SizedBox(height: 14),

              Expanded(
                child: Obx(() {
                  final list = favoritesController.favorites;

                  if (favoritesController.isLoading.value && list.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (favoritesController.errorMessage.value.isNotEmpty &&
                      list.isEmpty) {
                    return _buildError(favoritesController.errorMessage.value);
                  }

                  if (list.isEmpty) {
                    return _buildEmpty();
                  }

                  return RefreshIndicator(
                    onRefresh: favoritesController.fetchFavorites,
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: 24),
                      itemCount: list.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) =>
                          _buildFavouriteCard(list[index]),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(int count) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Favorites',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navyBlue,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '$count saved ${count == 1 ? 'city' : 'cities'}',
                style: const TextStyle(fontSize: 11, color: _mutedText),
              ),
            ],
          ),
        ),
        InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {
            if (Get.isRegistered<BottomNavController>()) {
              Get.find<BottomNavController>().onItemTapped(0);
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.blueColor,
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add, color: Colors.white, size: 15),
                SizedBox(width: 6),
                Text(
                  'Add',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFavouriteCard(Favorites favourite) {
    final city = favourite.city;
    final condition =
    (city?.weather?.condition?.label ?? city?.weather?.condition?.code ?? '')
        .toLowerCase();

    final temp = city?.weather?.temperatureC;
    final tempText = temp == null ? '--' : '${temp.round()}°';

    final note = (favourite.note ?? '').trim();

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14326BFF),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildWeatherTile(condition),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${city?.name ?? ''} $tempText',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyBlue,
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(Icons.edit, size: 11, color: _mutedText),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        note.isEmpty ? 'No note' : '\u201C$note\u201D',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10,
                          color: _mutedText,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 6),

          // Pencil -> edit note (PATCH)
          _actionButton(
            icon: Icons.edit,
            iconColor: AppColors.blueColor,
            background: const Color(0xFFE8EFFF),
            onTap: () => showFavoriteEditSheet(
              context,
              favourite: favourite,
              controller: favoritesController,
            ),
          ),

          const SizedBox(width: 6),

          // Trash -> delete favourite (DELETE)
          _actionButton(
            icon: Icons.delete_outline_rounded,
            iconColor: Colors.red,
            background: const Color(0xFFFFE9EC),
            onTap: () => showFavoriteDeleteDialog(
              context,
              favourite: favourite,
              controller: favoritesController,
            ),
          ),
        ],
      ),
    );
  }

  // EDIT FAVORITE NOTE
  Future<void> showFavoriteEditSheet(
      BuildContext context, {
        required Favorites favourite,
        required FavoritesController controller,
      }) async {
    final noteController = TextEditingController(
      text: favourite.note ?? '',
    );

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            24,
            24,
            MediaQuery.of(sheetContext).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Edit Favourite Note',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 18),

              TextField(
                controller: noteController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Add a note...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Obx(() {
                return SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blueColor,
                      foregroundColor: AppColors.pureWhite,
                    ),
                    onPressed: controller.isSaving.value
                        ? null
                        : () async {
                      final id = favourite.id;

                      if (id == null) return;

                      final success =
                      await controller.updateNote(
                        id,
                        noteController.text.trim(),
                      );

                      if (success &&
                          sheetContext.mounted) {
                        Navigator.pop(sheetContext);
                      }
                    },
                    child: Text(
                      controller.isSaving.value
                          ? 'Saving...'
                          : 'Save Changes',
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );

    noteController.dispose();
  }


// DELETE FAVORITE
  Future<void> showFavoriteDeleteDialog(
      BuildContext context, {
        required Favorites favourite,
        required FavoritesController controller,
      }) async {
    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Remove Favourite?'),
          content: Text(
            'Are you sure you want to remove '
                '${favourite.city?.name ?? 'this city'} '
                'from your favourites?',
          ),
          actions: [
            TextButton(
              onPressed: controller.isDeleting.value
                  ? null
                  : () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),

            Obx(() {
              return TextButton(
                onPressed: controller.isDeleting.value
                    ? null
                    : () async {
                  final id = favourite.id;

                  if (id == null) return;

                  final success =
                  await controller.deleteFavorite(id);

                  if (success &&
                      dialogContext.mounted) {
                    Navigator.pop(dialogContext);
                  }
                },
                child: Text(
                  controller.isDeleting.value
                      ? 'Deleting...'
                      : 'Delete',
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }),
          ],
        );
      },
    );
  }

  // Sun/cloud tile: yellow for sunny conditions, blue for cloudy / rainy
  Widget _buildWeatherTile(String condition) {
    final isRain = condition.contains('rain') ||
        condition.contains('drizzle') ||
        condition.contains('storm') ||
        condition.contains('thunder');
    final isPartly = condition.contains('partly');
    final isSunny = condition.contains('clear') || condition.contains('sun');

    Widget icon;
    Color tile;

    if (isRain) {
      tile = const Color(0xFFE8EFFF);
      icon = SvgPicture.asset(AppAssets.rainIcon, width: 21, height: 21);
    } else if (isPartly) {
      tile = const Color(0xFFFFF0C2);
      icon = SvgPicture.asset(AppAssets.cloudSunIcon, width: 21, height: 21);
    } else if (isSunny) {
      tile = const Color(0xFFFFF0C2);
      icon = const Icon(
        Icons.wb_sunny_outlined,
        color: Color(0xFFFFB800),
        size: 21,
      );
    } else {
      tile = const Color(0xFFE8EFFF);
      icon = Icon(
        Icons.cloud_outlined,
        color: AppColors.blueColor,
        size: 21,
      );
    }

    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: tile,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Center(child: icon),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required Color iconColor,
    required Color background,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 14, color: iconColor),
      ),
    );
  }

  Widget _buildEmpty() {
    return RefreshIndicator(
      onRefresh: favoritesController.fetchFavorites,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          const SizedBox(height: 80),
          Center(
            child: Icon(
              Icons.favorite_border,
              size: 44,
              color: AppColors.lightBlueColor,
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'No favourites yet',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.navyBlue,
              ),
            ),
          ),
          const SizedBox(height: 4),
          const Center(
            child: Text(
              'Save a city from Explore and it shows up here.',
              style: TextStyle(fontSize: 13, color: _mutedText),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: _mutedText),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: favoritesController.fetchFavorites,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}