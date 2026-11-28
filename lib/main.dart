import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/app/theme/color_scheme.dart';
import 'core/constants/url.dart';
import 'core/utils/AppUpdateService.dart';
import 'core/widgets/navigationBar/navigation_screen.dart';
import 'core/utils/utills.dart' as utills;
import 'features/buses/presentation/controller/data_source_controller.dart';
import 'core/storage/shared_pref.dart';
import 'features/flights/presentation/controller/user_profile_data_controller.dart';
import 'package:in_app_update/in_app_update.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await utills.checkAndSaveFlightToken();
  await SharedPref.loadAgentId();

  Get.put(DataSourceController(), permanent: true);
  Get.put(UserProfileDataController(), permanent: true);

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarBrightness: Brightness.dark,
  ));

  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.edgeToEdge,
  );

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]).then((value) => runApp(
      // DevicePreview(
      //   enabled: true,
      //   builder: (context) => MakeYourTripApp(),
      // ),

      MakeYourTripApp()));
}

class MakeYourTripApp extends StatelessWidget {
  MakeYourTripApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppUpdateService.checkForUpdate();
    });

    return ScreenUtilInit(
      designSize: Size(600, 800), // Set your base design size
      minTextAdapt: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          builder: (context, child) {
            return child ?? const SizedBox.shrink();
          },
          theme: ThemeData(
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                elevation: 2,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 24,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            // Define the default brightness and colors
            // brightness: Brightness.light,
            // primaryColor: Colors.red,
            colorScheme: ThemeColor.light,

            // Define the default font family
            fontFamily: 'Roboto',
          ),

          darkTheme: ThemeData(
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                elevation: 2,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 24,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            // Define the default brightness and colors
            // brightness: Brightness.light,
            // primaryColor: Colors.green,
            colorScheme: ThemeColor.light,

            // Define the default font family
            fontFamily: 'Roboto',
          ),

          home: NavigationScreen(), // Non-web platform
        );
      },
    );
  }
}

class MyBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}