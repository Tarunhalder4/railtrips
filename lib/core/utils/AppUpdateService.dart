
import 'dart:io';
import 'package:in_app_update/in_app_update.dart';
import '../constants/url.dart';

class AppUpdateService {

  static Future<void> checkForUpdate() async {
    if (!Platform.isAndroid) return;

    try {
      final updateInfo = await InAppUpdate.checkForUpdate();

      if (updateInfo.updateAvailability ==
          UpdateAvailability.updateAvailable) {

        // Critical update: Full screen update
        if (updateInfo.immediateUpdateAllowed) {
          await InAppUpdate.performImmediateUpdate();
        }

        // Normal update: Background download
        else if (updateInfo.flexibleUpdateAllowed) {
          await InAppUpdate.startFlexibleUpdate();

      //    await InAppUpdate.completeFlexibleUpdate();
        }
      }

      print("$TAG Update Availability: ${updateInfo.updateAvailability}");
      print("$TAG Available Version: ${updateInfo.availableVersionCode}");
      print("$TAG Immediate Allowed: ${updateInfo.immediateUpdateAllowed}");
      print("$TAG Flexible Allowed: ${updateInfo.flexibleUpdateAllowed}");
    } catch (e) {
      print('$TAG App update error: $e');
    }
  }
}
