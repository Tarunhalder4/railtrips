import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/core/constants/url.dart';
import 'package:makeyourtripapp/core/widgets/utils/log_out.dart';
import 'package:makeyourtripapp/features/profile/presentation/edit_profile_screen.dart';
import 'package:makeyourtripapp/core/widgets/utils/common_text_widget.dart';
import 'package:makeyourtripapp/core/storage/shared_pref.dart';
import 'package:makeyourtripapp/features/profile/presentation/passenger_details_bottom_sheet.dart';
import 'package:makeyourtripapp/features/support/my_rewards_screen.dart';
import 'package:makeyourtripapp/main.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../core/network/b2c_user_account_api.dart';
import '../../../core/utils/function.dart';
import '../../../core/utils/utills.dart';
import '../../flights/presentation/controller/user_profile_data_controller.dart';
import '../data/passenger_model.dart';

class MyAccountScreen extends StatelessWidget {
  MyAccountScreen({Key? key}) : super(key: key);

  final UserProfileDataController userProfileController = Get.find<UserProfileDataController>();
  final RxBool showAddPassenger = false.obs;
  RxList<PassengerModel> passengers = <PassengerModel>[].obs;

  Future<void> loadUserProfile() async {
    try {
      String? customerId = await SharedPref.getDataString("customer_id");
      if (customerId != null && customerId.isNotEmpty) {
        final profileModel = await B2cUserAccountApi.getCustomerProfile(customerId);
        final profileResponse = profileModel.toJson();
        userProfileController.updateFromResponse(profileResponse);
        await SharedPref.saveUserData(profileResponse);
      } else {
        Map<String, dynamic>? userData = await SharedPref.getUserData();
        if (userData != null) {
          userProfileController.updateFromResponse(userData);
        }
      }
    } catch (e) {
      print("Error loading user profile: $e");
      Map<String, dynamic>? userData = await SharedPref.getUserData();
      if (userData != null) {
        userProfileController.updateFromResponse(userData);
      }
    }
    loadPassengers();
  }

  Future<void> loadPassengers() async {
    passengers.value = await SharedPref.getPassengerData();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: loadUserProfile(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            backgroundColor: const Color(0xFFF5F6F8), // Modern light grey background
            body: Center(
              child: CircularProgressIndicator(color: Theme.of(context).primaryColor),
            ),
          );
        }

        return Scaffold(
          backgroundColor: const Color(0xFFF5F6F8), // Light grey bg to make cards pop
          appBar: AppBar(
            automaticallyImplyLeading: false,
            elevation: 0,
            centerTitle: true,
            backgroundColor: Colors.white,
            title: CommonTextWidget.PoppinsSemiBold(
              text: "My Profile",
              fontSize: 18,
              color: Colors.black87,
            ),
          ),
          body: SafeArea(
              child: ScrollConfiguration(
            behavior: MyBehavior(),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- 1. Profile Header Card ---
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Obx(
                          () => Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Avatar with PRO Badge
                              userProfileController.userId.isNotEmpty && userProfileController.userImage.value.isNotEmpty
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(50),
                                      child: Image.network(
                                        "${Url.customerProfileImage}${userProfileController.userImage.value}",
                                        height: 70,
                                        width: 70,
                                        fit: BoxFit.cover,
                                        loadingBuilder: (context, child, loadingProgress) {
                                          if (loadingProgress == null) {
                                            return child;
                                          }

                                          return Container(
                                            height: 70,
                                            width: 70,
                                            alignment: Alignment.center,
                                            color: Colors.grey.shade100,
                                            child: SizedBox(
                                              height: 25,
                                              width: 25,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: Theme.of(context).colorScheme.primary,
                                              ),
                                            ),
                                          );
                                        },
                                        errorBuilder: (context, error, stackTrace) => _buildDefaultAvatar(),
                                      ),
                                    )
                                  : _buildDefaultAvatar(),
                              const SizedBox(width: 16),

                              // User Details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Assuming name/phone is here. Using name for now.
                                    CommonTextWidget.PoppinsMedium(
                                      text: userProfileController.name.value.isNotEmpty ? userProfileController.name.value : "Name not Fill", // Fallback number
                                      color: Colors.black87,
                                      fontSize: 18,
                                    ),
                                    const SizedBox(height: 4),
                                    CommonTextWidget.PoppinsRegular(
                                      text: userProfileController.email.value.isNotEmpty ? userProfileController.email.value : "Email not added",
                                      color: Colors.grey.shade600,
                                      fontSize: 13,
                                    ),
                                  ],
                                ),
                              ),

                              // Edit Button
                              TextButton(
                                onPressed: () => Get.to(() => EditProfileScreen()),
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  "Edit",
                                  style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize: 14, fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  Obx(() {
                    return _buildMenuCard(
                        context: context,
                        showAddPassenger: showAddPassenger.value,
                        icon: Icons.person,
                        title: "Save Passenger Information",
                        subtitle: "Add/Edit passenger Information",
                        onTap: () {
                          if (showAddPassenger.value) {
                            showAddPassenger.value = false;
                          } else {
                            showAddPassenger.value = true;
                          }
                        },
                        iconColor: Theme.of(context).colorScheme.primary);
                  }),

                  const SizedBox(height: 16),

                  // --- 4. Other Menu Items ---
                  // _buildMenuCard(icon: Icons.language, title: "App Language", subtitle: "English", onTap: () {}, iconColor: Theme.of(context).colorScheme.primary),
                  // const SizedBox(height: 16),
                  _buildMenuCard(
                      icon: Icons.card_giftcard,
                      title: "My Rewards",
                      subtitle: "View all your rewards",
                      iconColor: Colors.orange,
                      onTap: () {
                        Get.to(() => MyRewardsScreen());
                      }),
                  const SizedBox(height: 16),
                  _buildMenuCard(
                      icon: Icons.privacy_tip_outlined,
                      title: "Privacy Policy",
                      subtitle: "Read our privacy terms",
                      onTap: () {
                        launchPrivacyPolicy("https://tripelco.com/Home/Privacy");
                      },
                      iconColor: Theme.of(context).colorScheme.primary),

                  const SizedBox(height: 16),
                  _buildMenuCard(
                      icon: Icons.people_alt,
                      title: "About Us",
                      subtitle: "Read our About us",
                      onTap: () {
                        launchPrivacyPolicy("https://tripelco.com/Home/AboutUs");
                      },
                      iconColor: Theme.of(context).colorScheme.primary),

                  const SizedBox(height: 16),
                  _buildMenuCard(
                      icon: Icons.file_present_sharp,
                      title: "Trems and Conditions",
                      subtitle: "Read our Trems and Conditions",
                      onTap: () {
                        launchPrivacyPolicy("https://tripelco.com/Home/TermsAndConditions");
                      },
                      iconColor: Theme.of(context).colorScheme.primary),
                  const SizedBox(height: 16),

                  _buildMenuCard(
                      icon: Icons.share,
                      title: "Share App",
                      subtitle: "Share app to other",
                      onTap: () {
                        shareApp();
                      },
                      iconColor: Theme.of(context).colorScheme.primary),
                  const SizedBox(height: 16),

                  FutureBuilder<PackageInfo>(
                    future: PackageInfo.fromPlatform(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const SizedBox();
                      }

                      if (!snapshot.hasData) {
                        return const SizedBox();
                      }

                      final info = snapshot.data!;
                      return _buildMenuCard(
                        icon: Icons.app_blocking,
                        title: "App Version",
                        subtitle: "${info.version}+${info.buildNumber}",
                        iconColor: Theme.of(context).colorScheme.primary,
                        onTap: () {},
                      );
                    },
                  ),
                  const SizedBox(height: 16),

                  _buildMenuCard(
                    icon: Icons.logout,
                    title: "Log out",
                    subtitle: '',
                    iconColor: Theme.of(context).colorScheme.primary,
                    onTap: () {
                      logout();
                    },
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          )),
        );
      },
    );
  }

  Future<void> openPassengerBottomSheet({PassengerModel? passenger, required BuildContext context}) async {
    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return PassengerDetailsBottomSheet(
          passenger: passenger,
        );
      },
    );

    if (result == true) {
      await loadPassengers();
    }
  }

  // Helper widget for Default Avatar
  Widget _buildDefaultAvatar() {
    return Container(
      height: 70,
      width: 70,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey.shade200,
      ),
      child: const Icon(Icons.person, size: 40, color: Colors.grey),
    );
  }

  // Reusable Widget for Menu Cards
  Widget _buildMenuCard({required IconData icon, required String title, required String subtitle, required VoidCallback onTap, Color iconColor = Colors.green, bool showAddPassenger = false, BuildContext? context}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: iconColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: iconColor, size: 22),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonTextWidget.PoppinsSemiBold(
                          text: title,
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                        const SizedBox(height: 2),
                        if (subtitle.isNotEmpty)
                          CommonTextWidget.PoppinsRegular(
                            text: subtitle,
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                ],
              ),
              const SizedBox(height: 8),
              if (showAddPassenger) ...[
                 const SizedBox(height: 14),
                Divider(height: 1, color: Colors.grey.shade200),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      if (context != null) {
                        openPassengerBottomSheet(context: context);
                      }
                    },
                    icon: Icon(
                      Icons.person_add_alt_1_outlined,
                      size: 18,
                      color: iconColor,
                    ),
                    label: Text(
                      "Add New Passenger",
                      style: TextStyle(
                        color: iconColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 13.5,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: iconColor.withValues(alpha: 0.06),
                      side: BorderSide(
                        color: iconColor.withValues(alpha: 0.45),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Obx(() {
                  if (passengers.isEmpty) {
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FB),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.people_outline,
                            size: 36,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "No saved passengers yet",
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "Save travellers for faster booking",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: passengers.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (itemContext, index) {
                      final passenger = passengers[index];
                      return _buildSavedPassengerCard(
                        context: itemContext,
                        passenger: passenger,
                        index: index,
                        accentColor: iconColor,
                      );
                    },
                  );
                }),
              ]
            ],
          )),
    );
  }

  Widget _buildSavedPassengerCard({
    required BuildContext context,
    required PassengerModel passenger,
    required int index,
    required Color accentColor,
  }) {
    final name = passenger.displayName;
    final nameParts = name.split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList();
    final initials = nameParts.isEmpty
        ? '?'
        : nameParts.length == 1
            ? nameParts.first[0].toUpperCase()
            : '${nameParts.first[0]}${nameParts.last[0]}'.toUpperCase();

    final gender = (passenger.gender ?? '').trim();
    final genderLower = gender.toLowerCase();
    final IconData genderIcon = genderLower.contains('female')
        ? Icons.female
        : genderLower.contains('trans')
            ? Icons.transgender
            : Icons.male;

    final mobile = passenger.mobileNumber.trim();
    final nationality = passenger.nationality.trim();
    final dob = passenger.dateOfBirth.trim();
    final passport = passenger.passportNumber.trim();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: Avatar + Name + Edit/Delete
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: accentColor.withValues(alpha: 0.12),
                child: Text(
                  initials,
                  style: TextStyle(
                    color: accentColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 13.5,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name.isNotEmpty ? name : "Unnamed Passenger",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    if (mobile.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(
                            Icons.phone_outlined,
                            size: 13,
                            color: Colors.grey.shade600,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            mobile,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 4),
              InkWell(
                onTap: () {
                  openPassengerBottomSheet(
                    context: context,
                    passenger: passenger,
                  );
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.edit_outlined,
                    size: 17,
                    color: accentColor,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              InkWell(
                onTap: () async {
                  final shouldDelete = await showDialog<bool>(
                    context: context,
                    builder: (dialogContext) => AlertDialog(
                      title: const Text("Delete Passenger"),
                      content: Text(
                        "Remove ${name.isNotEmpty ? name : 'this passenger'} from saved list?",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(dialogContext).pop(false),
                          child: const Text("Cancel"),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(dialogContext).pop(true),
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.redAccent,
                          ),
                          child: const Text("Delete"),
                        ),
                      ],
                    ),
                  );
                  if (shouldDelete == true) {
                    await SharedPref.removePassenger(index);
                    await loadPassengers();
                  }
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.delete_outline,
                    size: 17,
                    color: Colors.redAccent,
                  ),
                ),
              ),
            ],
          ),

          // Info pills row
          if (gender.isNotEmpty ||
              passenger.age.trim().isNotEmpty ||
              nationality.isNotEmpty ||
              dob.isNotEmpty ||
              passport.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                if (gender.isNotEmpty)
                  _buildPassengerInfoChip(icon: genderIcon, label: gender),
                if (passenger.age.trim().isNotEmpty)
                  _buildPassengerInfoChip(
                    icon: Icons.person_outline,
                    label: "${passenger.age.trim()} yrs",
                  ),
                if (nationality.isNotEmpty)
                  _buildPassengerInfoChip(
                    icon: Icons.public,
                    label: nationality,
                  ),
                if (dob.isNotEmpty)
                  _buildPassengerInfoChip(
                    icon: Icons.cake_outlined,
                    label: dob,
                  ),
                if (passport.isNotEmpty)
                  _buildPassengerInfoChip(
                    icon: Icons.badge_outlined,
                    label: passport,
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPassengerInfoChip({
    required IconData icon,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: Colors.grey.shade600),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              color: Colors.grey.shade800,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
