import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Utils/color_scheme.dart';
import 'Screens/NavigationSCreen/navigation_screen.dart';
import 'Controller/data_source_controller.dart';
import 'Controller/FlightController/user_profile_data_controller.dart';
import 'Screens/Utills/UtillsFunction/utills.dart' as utills;
import 'Utils/shared_pref.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await utills.checkAndSaveFlightToken();

  SharedPref.loadAgentId();

  // Initialize controllers early
  Get.put(DataSourceController(), permanent: true);
  // UserProfileDataController will automatically load data from SharedPref in onInit()
  Get.put(UserProfileDataController(), permanent: true);

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarBrightness: Brightness.dark,
  ));
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.immersiveSticky,
  );
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]).then((value) => runApp(
      // DevicePreview(
      //   enabled: true,
      //   builder: (context) => MakeYourTripApp(),
      // ),

      MakeYourTripApp()
  ));
}

class MakeYourTripApp extends StatelessWidget {
  MakeYourTripApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(600, 800), // Set your base design size
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: GetMaterialApp(
            debugShowCheckedModeBanner: false,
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

            //home: kIsWeb ? WebFlightSearch() : NavigationScreen()),

            home:
                //kIsWeb
                //     ? Builder(
                //         builder: (context) {
                //           // Get screen width using screenWidth(context)
                //           final screenWidth = utills.screenWidth(context);
                //
                //           // Define breakpoints
                //           const smallScreenWidth =
                //               600; // Small screen (e.g., mobile)
                //           const mediumScreenWidth =
                //               1000; // Medium screen (e.g., tablet)
                //
                //           // Return different screens based on screen width
                //           if (screenWidth < smallScreenWidth) {
                //             // return MobileFlightSearch(); // Screen for small web screens
                //             //return WebFlightSearchResult();
                //             return UserProfileEditPageWeb();
                //           } else if (screenWidth < mediumScreenWidth) {
                //             //return TabFlightSearch(); // Screen for medium web screens
                //             //return WebFlightSearchResult();
                //             return UserProfileEditPageWeb();
                //           } else {
                //             // return WebFlightSearch(); // Screen for large web screens
                //             //return WebFlightSearchResult(); // Screen for large web screens
                //             return UserProfileEditPageWeb(); // Screen for large web screens
                //           }
                //         },
                //       )
                //     :
                NavigationScreen(), // Non-web platform
            // :PlaneSeatLayout(rows: 30,columns:6),
            //:SeatSelectionScreen()
          ),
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

// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:device_preview/device_preview.dart'; // 👈 add this
// import 'package:makeyourtripapp/user_profile_edit_page_web.dart';
// import 'Screens/NavigationSCreen/navigation_screen.dart';
// import 'Controller/data_source_controller.dart';
// import 'Screens/Utills/UtillsFunction/utills.dart' as utills;
//
// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await utills.checkAndSaveFlightToken();
//
//   // Initialize DataSourceController early
//   Get.put(DataSourceController(), permanent: true);
//
//   SystemChrome.setSystemUIOverlayStyle(
//     const SystemUiOverlayStyle(statusBarBrightness: Brightness.dark),
//   );
//
//   SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
//
//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]).then(
//         (value) => runApp(
//       DevicePreview(
//         enabled: !kReleaseMode, // 👈 Only enable in debug mode
//         builder: (context) => MakeYourTripApp(),
//       ),
//     ),
//   );
// }
//
// class MakeYourTripApp extends StatelessWidget {
//   const MakeYourTripApp({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: const Size(600, 800), // Base design size
//       minTextAdapt: true,
//       builder: (context, child) {
//         return GetMaterialApp(
//           useInheritedMediaQuery: true, // 👈 Required for DevicePreview
//           locale: DevicePreview.locale(context), // 👈 Required for DevicePreview
//           builder: DevicePreview.appBuilder, // 👈 Required for DevicePreview
//           debugShowCheckedModeBanner: false,
//           theme: ThemeData(
//             brightness: Brightness.light,
//             primaryColor: Colors.blue,
//             fontFamily: 'Roboto',
//           ),
//           home: kIsWeb
//               ? Builder(
//             builder: (context) {
//               final screenWidth1 = utills.screenWidth(context);
//               const smallScreenWidth = 600;
//               const mediumScreenWidth = 1000;
//
//               if (screenWidth1 < smallScreenWidth) {
//                 return UserProfileEditPageWeb();
//               } else if (screenWidth1 < mediumScreenWidth) {
//                 return UserProfileEditPageWeb();
//               } else {
//                 return UserProfileEditPageWeb();
//               }
//             },
//           )
//               : NavigationScreen(),
//         );
//       },
//     );
//   }
// }
//
// class MyBehavior extends ScrollBehavior {
//   @override
//   Widget buildOverscrollIndicator(
//       BuildContext context, Widget child, ScrollableDetails details) {
//     return child;
//   }
// }
