import 'package:get/get.dart';


import '../model/get_favorites_model.dart';
import '../services/api_services/api_endpoints.dart';
import '../services/api_services/api_services.dart';

class FavoritesController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    fetchFavorites();
  }
  // JSON key the PATCH body uses for the note. The favourites response
  // returns it as "note", so the same key is sent back.
  static const String _noteKey = 'note';

  final RxList<Favorites> favorites = <Favorites>[].obs;

  final RxBool isLoading = false.obs;

  // true while the edit sheet's PATCH request is running ("Saving...")
  final RxBool isSaving = false.obs;

  // true while the delete dialog's DELETE request is running
  final RxBool isDeleting = false.obs;

  final RxString errorMessage = ''.obs;

  String _readable(Object e) => e.toString().replaceFirst('Exception: ', '');

  // GET {{baseUrl}}/favorites
  Future<void> fetchFavorites() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final responseFromAPI = await ApiServices().getMethodWithToken(
        ApiEndpoints.favEndpoints,
        isAccessToken: true,
      );

      final result = getFavoritesModelFromJson(responseFromAPI);
      favorites.assignAll(result.data ?? []);
    } catch (e) {
      errorMessage.value = _readable(e);
    } finally {
      isLoading.value = false;
    }
  }

  // PATCH {{baseUrl}}/favorites/{{favoriteId}}
  // Returns true when the note was saved so the sheet knows it can close.
  Future<bool> updateNote(int favouriteId, String note) async {
    try {
      isSaving.value = true;

      await ApiServices().patchMethod(
        ApiEndpoints.getFavoritesByIdUrl(favouriteId),
        {_noteKey: note},
      );

      final index = favorites.indexWhere((f) => f.id == favouriteId);
      if (index != -1) {
        final old = favorites[index];
        favorites[index] = Favorites(
          id: old.id,
          note: note,
          createdAt: old.createdAt,
          city: old.city,
        );
      }

      Get.snackbar('Success', 'Favourite updated');
      return true;
    } catch (e) {
      Get.snackbar('Error', _readable(e));
      return false;
    } finally {
      isSaving.value = false;
    }
  }

  // DELETE {{baseUrl}}/favorites/{{favoriteId}}
  // Returns true when the favourite was removed so the dialog can close.
  Future<bool> deleteFavorite(int favouriteId) async {
    try {
      isDeleting.value = true;

      await ApiServices().deleteMethod(
        ApiEndpoints.getFavoritesByIdUrl(favouriteId),
      );

      favorites.removeWhere((f) => f.id == favouriteId);

      Get.snackbar('Success', 'Removed from favourites');
      return true;
    } catch (e) {
      Get.snackbar('Error', _readable(e));
      return false;
    } finally {
      isDeleting.value = false;
    }
  }
}