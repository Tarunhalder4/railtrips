import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showAccountDialog() {
  final emailController = TextEditingController();
  final codeController = TextEditingController();

  bool codeSent = false;

  Get.dialog(
    StatefulBuilder(
      builder: (context, setState) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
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
                        "Your Account",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // =========================
                // DESCRIPTION
                // =========================
                const Text(
                  "Enter your email before payment. "
                      "An existing Account logs in. "
                      "A new email signs up.",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 20),

                // =========================
                // EMAIL
                // =========================
                const Text(
                  "Email",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: "Enter your email",
                    prefixIcon: const Icon(Icons.email_outlined),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // =========================
                // CODE FIELD
                // =========================
                if (codeSent) ...[
                  const Text(
                    "Code",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextFormField(
                    controller: codeController,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    decoration: InputDecoration(
                      hintText: "Enter verification code",
                      prefixIcon: const Icon(Icons.lock_outline),
                      counterText: "",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                ],

                // =========================
                // BUTTONS
                // =========================
                Row(
                  children: [

                    // BACK BUTTON
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          if (codeSent) {
                            setState(() {
                              codeSent = false;
                              codeController.clear();
                            });
                          } else {
                            Get.back();
                          }
                        },
                        child: const Text("Back"),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // SEND CODE / LOGIN
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {

                          // =====================
                          // SEND CODE
                          // =====================
                          if (!codeSent) {

                            final email =
                            emailController.text.trim();

                            if (email.isEmpty) {
                              Get.snackbar(
                                "Email Error",
                                "Please enter your email",
                                backgroundColor: Colors.red,
                                colorText: Colors.white,
                                snackPosition: SnackPosition.TOP,
                                margin: const EdgeInsets.all(16),
                              );

                              return;
                            }

                            if (!GetUtils.isEmail(email)) {
                              Get.snackbar(
                                "Email Error",
                                "Please enter a valid email",
                                backgroundColor: Colors.red,
                                colorText: Colors.white,
                                snackPosition: SnackPosition.TOP,
                                margin: const EdgeInsets.all(16),
                              );

                              return;
                            }

                            // API call here
                            // sendCode(email);

                            setState(() {
                              codeSent = true;
                            });

                            return;
                          }

                          // =====================
                          // LOGIN
                          // =====================

                          final code =
                          codeController.text.trim();

                          if (code.isEmpty) {
                            Get.snackbar(
                              "Code Error",
                              "Please enter verification code",
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                              snackPosition: SnackPosition.TOP,
                              margin: const EdgeInsets.all(16),
                            );

                            return;
                          }

                          // API LOGIN HERE
                          // login(emailController.text, code);

                          print(
                            "Email: ${emailController.text}",
                          );

                          print(
                            "Code: $code",
                          );
                        },

                        child: Text(
                          codeSent ? "Login" : "Send",
                        ),
                      ),
                    ),
                  ],
                ),

                // =========================
                // SEND NEW CODE
                // =========================
                if (codeSent) ...[
                  const SizedBox(height: 12),

                  Center(
                    child: TextButton(
                      onPressed: () {

                        final email =
                        emailController.text.trim();

                        // API call
                        // sendCode(email);

                        Get.snackbar(
                          "Code Sent",
                          "A new verification code has been sent",
                          backgroundColor: Colors.green,
                          colorText: Colors.white,
                          snackPosition: SnackPosition.TOP,
                          margin: const EdgeInsets.all(16),
                        );
                      },
                      child: const Text(
                        "Send a new code",
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    ),
  );
}