import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/Constants/colors.dart';
import 'package:makeyourtripapp/Constants/images.dart';
import 'package:makeyourtripapp/Controller/flight_search_controller.dart';
import 'package:makeyourtripapp/Screens/Utills/UtillsFunction/utills.dart';
import 'package:makeyourtripapp/FlightScreens/one_two_way_search_page.dart';
import '../../../../Utils/animated_page.dart';

class FlightSearchScreen extends StatelessWidget {
  FlightSearchScreen({Key? key}) : super(key: key);
  final FlightSearchTabController flightSearchTabController =
  Get.put(FlightSearchTabController());

  @override
  Widget build(BuildContext context) {
    final width = screenWidth(context);
   // final height = screenHeight(context);
    final isTablet = width > 600;

    // Responsive header height
    // final headerHeight = isTablet ? height * 0.28 : height * 0.25;
    // // Responsive tab bar top position
    // final tabBarTop = isTablet ? headerHeight * 0.95 : headerHeight * 0.87;
    // // Responsive padding
    // final horizontalPadding = isTablet ? 40.0 : 20.0;

    return Scaffold(
      backgroundColor: white,
      body: Stack(
        children: [
          // Main Content Column
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section with Airplane Image
              // Container(
              //   height: headerHeight,
              //   width: width,
              //   decoration: BoxDecoration(
              //     image: DecorationImage(
              //       image: AssetImage(flightSearchTopImage),
              //       fit: BoxFit.cover,
              //       colorFilter: ColorFilter.mode(
              //         Theme.of(context).colorScheme.onPrimary
              //             .withOpacity(0.20),
              //         BlendMode.srcOver,
              //       ),
              //     ),
              //   ),
              //   child: Stack(
              //     children: [
              //       // Back Button
              //       Positioned(
              //         top: isTablet ? 50 : 40,
              //         left: horizontalPadding,
              //         child: InkWell(
              //           onTap: () {
              //             Get.back();
              //           },
              //           child: Container(
              //             padding: EdgeInsets.all(isTablet ? 10 : 8),
              //             decoration: BoxDecoration(
              //               color: Colors.white.withOpacity(0.2),
              //               shape: BoxShape.circle,
              //             ),
              //             child: Icon(
              //               Icons.arrow_back,
              //               color: white,
              //               size: isTablet ? 28 : 24,
              //             ),
              //           ),
              //         ),
              //       ),
              //       // Title
              //       Positioned(
              //         top: isTablet ? 60 : 50,
              //         left: 0,
              //         right: 0,
              //         child: Center(
              //           child: Text(
              //             "Flight Search",
              //             style: TextStyle(
              //               color: white,
              //               fontSize: isTablet ? 36 : 28,
              //               fontWeight: FontWeight.bold,
              //               letterSpacing: 1.2,
              //               shadows: [
              //                 Shadow(
              //                   color: Colors.black.withOpacity(0.3),
              //                   blurRadius: 4,
              //                   offset: Offset(0, 2),
              //                 ),
              //               ],
              //             ),
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              //

              // TabBar positioned over header
              Container(
                height: isTablet ? 55 : 50,
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(isTablet ? 12 : 8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: TabBar(
                  isScrollable: false,
                  indicatorSize: TabBarIndicatorSize.label,
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 20 : 16,
                    vertical: isTablet ? 8 : 6,
                  ),
                  labelPadding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 24 : 16,
                  ),
                  tabs: flightSearchTabController.myTabs,
                  unselectedLabelColor: Theme.of(context).primaryColor,
                  labelStyle: TextStyle(
                    fontFamily: "PoppinsSemiBold",
                    fontSize: isTablet ? 16 : 14,
                  ),
                  unselectedLabelStyle: TextStyle(
                    fontFamily: "PoppinsMedium",
                    fontSize: isTablet ? 16 : 14,
                  ),
                  labelColor: Theme.of(context).colorScheme.secondary,
                  controller: flightSearchTabController.controller,
                  indicatorColor: Theme.of(context).colorScheme.secondary,
                  indicatorWeight: 3,
                  indicator: UnderlineTabIndicator(
                    borderSide: BorderSide(
                      width: 3,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    insets: EdgeInsets.symmetric(
                      horizontal: isTablet ? 20 : 16,
                    ),
                  ),
                ),
              ),

              // Content Area with TabBarView
              Expanded(
                child: Container(
                  //margin: EdgeInsets.only(top: isTablet ? 60 : 50),
                  child: TabBarView(
                    controller: flightSearchTabController.controller,
                    children: [
                      // AnimatedPage(
                      //   child: OneAndTwoWaySearchPage(1),
                      // ),
                      //
                      // AnimatedPage(
                      //   child: OneAndTwoWaySearchPage(2),
                      // ),
                      OneAndTwoWaySearchPage(1),
                      OneAndTwoWaySearchPage(2)
                      // MultipleWaySearchPage(journeyType:3),
                    ],
                  ),
                ),
              ),

            ],
          ),


        ],
      ),
    );
  }
}

class InfoRowCard extends StatelessWidget {
  final IconData? leftIcon;
  final String? title1;
  final String? title2;
  final String? title3;
  final IconData? rightIcon;
  final String? title4;
  final String? title5;
  final VoidCallback? onTapLeft;
  final VoidCallback? onTapRight;

  const InfoRowCard({
    super.key,
    this.leftIcon,
    this.title1,
    this.title2,
    this.title3,
    this.rightIcon,
    this.title4,
    this.title5,
    this.onTapLeft,
    this.onTapRight,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(
        horizontal: 0,
        vertical: 8,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: colorScheme.outline.withValues(alpha: 0.15),
        ),
      ),
      color: colorScheme.surface,
      child: InkWell(
        onTap: onTapLeft,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [

              // LEFT ICON
              if (leftIcon != null)
                Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    leftIcon,
                    color: colorScheme.onPrimaryContainer,
                    size: 26,
                  ),
                ),

              if (leftIcon != null)
                const SizedBox(width: 14),

              // TITLES
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    if (title1 != null)
                      Text(
                        title1!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colorScheme.onSurface,
                        ),
                      ),

                    if (title2 != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        title2!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],

                    if (title3 != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        title3!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // RIGHT ICON + TITLE
              if (rightIcon != null || title4 != null) ...[
                const SizedBox(width: 12),

                InkWell(onTap: onTapRight, child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (rightIcon != null)
                      if (rightIcon != null)
                        Container(
                          width: 35,
                          height: 35,
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            rightIcon,
                            color: colorScheme.onPrimaryContainer,
                            size: 26,
                          ),
                        ),

                    SizedBox(width: 10,),

                    if (rightIcon != null && title4 != null)
                      const SizedBox(height: 4),

                    Column(children: [
                      if (title4 != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          title4!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],

                      if (title5 != null) ...[
                        const SizedBox(height: 3),
                        Text(
                          title5!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],)


                  ],
                ),)

              ],
            ],
          ),
        ),
      ),
    );
  }
}


class GradientButton extends StatelessWidget {
  final String? text;
  final IconData? icon;
  final VoidCallback? onPressed;

  const GradientButton({
    super.key,
    this.text,
    this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.primary,
            colorScheme.secondary,
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  color: colorScheme.onPrimary,
                  size: 22,
                ),
                const SizedBox(width: 8),
              ],

              if (text != null)
                Text(
                  text!,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(
                    color: colorScheme.onPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}