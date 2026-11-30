import 'dart:async';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

void showSupportAnswerSheet({
  required String title,
  required String description,
}) {
  final RxnBool feedback = RxnBool();
  final RxBool showThankYou = false.obs;

  Timer? feedbackTimer;

  Get.bottomSheet(
    Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(32, 20, 32, 28),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Close Button
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () {
                  feedbackTimer?.cancel();
                  Get.back();
                },
                icon: const Icon(
                  Icons.close,
                  size: 27,
                  color: Colors.black,
                ),
                padding: EdgeInsets.zero,
              ),
            ),

            // Title
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
                height: 1.3,
              ),
            ),

            // Scrollable Content
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF555555),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Feedback Section
            Obx(() {
              if (showThankYou.value) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    'Thank you for your feedback!',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.green,
                    ),
                  ),
                );
              }

              return Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Was this helpful?',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF555555),
                      ),
                    ),
                  ),

                  // Like Button
                  IconButton(
                    onPressed: () {
                      if (feedback.value != null) return;

                      feedback.value = true;

                      feedbackTimer = Timer(
                        const Duration(milliseconds:500),
                            () {
                          showThankYou.value = true;
                        },
                      );
                    },
                    icon: Icon(
                      feedback.value == true
                          ? Icons.thumb_up
                          : Icons.thumb_up_outlined,
                      size: 20,
                      color: feedback.value == true
                          ? Theme.of(Get.context!)
                          .colorScheme.primary
                          : Colors.black54,
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Dislike Button
                  IconButton(
                    onPressed: () {
                      if (feedback.value != null) return;

                      feedback.value = false;

                      feedbackTimer = Timer(
                        const Duration(milliseconds:500),
                            () {
                          showThankYou.value = true;
                        },
                      );
                    },
                    icon: Icon(
                      feedback.value == false
                          ? Icons.thumb_down
                          : Icons.thumb_down_outlined,
                      size: 20,
                      color: feedback.value == false
                          ? Theme.of(Get.context!)
                          .colorScheme.primary
                          : Colors.black54,
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    enableDrag: true,
  ).whenComplete(() {
    feedbackTimer?.cancel();
  });
}
