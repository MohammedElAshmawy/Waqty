import 'package:geolocator/geolocator.dart';
import 'package:wqty/core/services/cache_helper.dart';
import 'package:wqty/core/utils/app_strings.dart';

class YourLocation{

  static Future<void> getLocation() async {
    LocationPermission permission;
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (serviceEnabled) {
      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.deniedForever) {
        return;
      }
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission != LocationPermission.whileInUse &&
            permission != LocationPermission.always) {
          return;
        }
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      await CacheHelper.setDataInShared(key: AppStrings.saveLatitudeToShared,value: position.latitude);
      await CacheHelper.setDataInShared(key: AppStrings.saveLongitudeToShared,value: position.longitude);
    }else{
      return ;
    }
  }
}