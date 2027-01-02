import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/function.dart';

class CommonDateSelector {
  final List<DateTime> dates;

  final RxInt selectedIndex;
  final Rx<DateTime> selectedDate;
  final RxInt showMonth;

  final Function(DateTime) onDateSelected;

  final String selectedText;
  final String unselectedText;

  final double height;
  final double itemWidth;

  final Color selectedColor;

  late final ScrollController scrollController;

  CommonDateSelector({
    required this.dates,
    required this.selectedIndex,
    required this.selectedDate,
    required this.showMonth,
    required this.onDateSelected,
    this.selectedText = 'Selected',
    this.unselectedText = 'View',
    this.height = 50,
    this.itemWidth = 80,
    this.selectedColor = Colors.blue,
  }) {
    scrollController = ScrollController();
    scrollController.addListener(_onScroll);
  }

  // Date selector UI
  Widget build() {
    return SizedBox(
      height: height,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Transform.rotate(
              angle: 4.7124,
              child: Obx(
                    () => Text(monthShort(showMonth.value)),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              controller: scrollController,
              scrollDirection: Axis.horizontal,
              itemCount: dates.length,
              itemBuilder: (context, index) {
                final date = dates[index];

                return Obx(
                      () => buildDateCard(
                    date: date,
                    isSelected: selectedIndex.value == index,
                    selectedText: selectedText,
                    unselectedText: unselectedText,
                    selectedColor: selectedColor,
                    width: itemWidth,
                    onDateSelected: (date) {
                      selectedIndex.value = index;
                      selectedDate.value = date;
                      showMonth.value = date.month;

                      onDateSelected(date);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Scroll listener
  void _onScroll() {
    if (!scrollController.hasClients || dates.isEmpty) return;

    final index = (scrollController.offset / (itemWidth + 1)).round();

    if (index >= 0 && index < dates.length) {
      final date = dates[index];

      if (showMonth.value != date.month) {
        showMonth.value = date.month;
      }
    }
  }

  // Date card
  Widget buildDateCard({
    required DateTime date,
    required bool isSelected,
    required Function(DateTime) onDateSelected,
    required String selectedText,
    required String unselectedText,
    required Color selectedColor,
    required double width,
  }) {
    return GestureDetector(
      onTap: () => onDateSelected(date),
      child: Container(
        width: width,
        // margin: const EdgeInsets.symmetric(horizontal: 4),
        // padding: const EdgeInsets.only(top: 4, bottom: 4),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected
                  ? selectedColor
                  : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Column(
          children: [
            Text(
              "${intChangeInWeekday(date.weekday)}, ${date.day}",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? selectedColor : Colors.black,
              ),
            ),
           //const SizedBox(height: 4),
            Text(
              isSelected ? selectedText : unselectedText,
              style: TextStyle(
                fontSize: 10,
                color: isSelected ? selectedColor : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Dispose resources
  void dispose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
  }
}
