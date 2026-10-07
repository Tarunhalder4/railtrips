import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:makeyourtripapp/TrainScreens/account_or_payment_dialog/payment_dialog_controller.dart';
import 'package:makeyourtripapp/PaymentGetway/booking_type_enum.dart';
import '../../PaymentGetway/main_payment_screen.dart';

void showAccountDialog(BuildContext context) {
  final controller = Get.put(PaymentDialogController());

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Obx(() {
            if (controller.loginSuccess.value) {
              return _paymentView(
                context: dialogContext,
                controller: controller,
              );
            }

            return _accountView(
              context: dialogContext,
              controller: controller,
            );
          }),
        ),
      );
    },
  );
}

Widget _accountView({
  required BuildContext context,
  required PaymentDialogController controller,
}) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // HEADER
      Row(
        children: [
          const Expanded(
            child: Text(
              "Your Account",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              //Get.back();
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.close),
          ),
        ],
      ),

      const SizedBox(height: 10),

      const Text(
        "Enter your email before payment. "
        "An existing Account logs in. "
        "A new email signs up.",
      ),

      const SizedBox(height: 20),

      Obx(() {
        if (controller.isLoading.value) {
          return Center(child: const CircularProgressIndicator());
        }
        return const SizedBox.shrink();
      }),

      const Text(
        "Email",
        style: TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),

      const SizedBox(height: 8),

      TextFormField(
        controller: controller.emailController,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          hintText: "Enter your email",
          prefixIcon: const Icon(
            Icons.email_outlined,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),

      const SizedBox(height: 16),

      // CODE
      Obx(
        () {
          if (!controller.codeSent.value) {
            return const SizedBox.shrink();
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Code",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: controller.codeController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: InputDecoration(
                  hintText: "Enter verification code",
                  prefixIcon: const Icon(
                    Icons.lock_outline,
                  ),
                  counterText: "",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          );
        },
      ),

      // BUTTONS
      Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                controller.back(context);
              },
              child: const Text("Back"),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Obx(
              () => ElevatedButton(
                onPressed: controller.codeSent.value ? controller.login : controller.sendCode,
                child: Text(
                  controller.codeSent.value ? "Login" : "Send",
                ),
              ),
            ),
          ),
        ],
      ),

      // SEND NEW CODE
      Obx(
        () {
          if (!controller.codeSent.value) {
            return const SizedBox.shrink();
          }

          return Center(
            child: TextButton(
              onPressed: controller.sendCode,
              child: const Text(
                "Send a new code",
              ),
            ),
          );
        },
      ),
    ],
  );
}

Widget _paymentView({
  required BuildContext context,
  required PaymentDialogController controller,
}) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // =========================
      // HEADER
      // =========================

      Row(
        children: [
          const Expanded(
            child: Text(
              "Payment",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              //Get.back();
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.close),
          ),
        ],
      ),

      const SizedBox(height: 16),

      // =========================
      // TRAIN DETAILS
      // =========================

      const Text(
        "12345 - Rajdhani Express",
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 8),

      const Text(
        "Delhi → Gwalior",
        style: TextStyle(
          fontSize: 14,
        ),
      ),

      const SizedBox(height: 8),

      const Text(
        "10/10/2026 • SL • 10:30 AM",
        style: TextStyle(
          fontSize: 14,
        ),
      ),

      const SizedBox(height: 8),

      Text(
        "Mobile: 9876543210",
        style: const TextStyle(
          fontSize: 14,
        ),
      ),

      const SizedBox(height: 8),

      Text(
        "Email: ${controller.emailController.text}",
        style: const TextStyle(
          fontSize: 14,
        ),
      ),

      const SizedBox(height: 20),

      // =========================
      // AMOUNT
      // =========================

      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey.shade300,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Amount",
                  style: TextStyle(
                    fontSize: 15,
                  ),
                ),
                Text(
                  "₹ 655",
                  style: TextStyle(
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Total",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "₹ 655",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      const SizedBox(height: 20),

      // =========================
      // BUTTONS
      // =========================

      Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                // Payment se Account view par
                controller.loginSuccess.value = false;
              },
              child: const Text("Back"),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                print("Pay Now");

                // Payment API
                Navigator.of(context).pop();
                Get.to(MainPaymentScreen(
                  bookingRequest: "",
                  bookingType: BookingType.Train,
                  totalAmount: 400.0,
                ));
              },
              child: const Text(
                "Pay Now",
              ),
            ),
          ),
        ],
      ),
    ],
  );
}
