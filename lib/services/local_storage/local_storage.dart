import 'package:get_storage/get_storage.dart';
// function to save data in local storage and return key
class LocalStorage {

  static String saveData ({required String key, required String dataToSave}){
    final box = GetStorage();
    box.write(key, dataToSave);
    return key;
  }
  static String getData ({required String key}){
    final box = GetStorage();
    return box.read(key)??"";
  }
}