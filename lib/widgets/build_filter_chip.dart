import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/all_booking_controller.dart';


class BuildFilterChip extends StatelessWidget {

  final String label ;
   const BuildFilterChip({
    super.key,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AllBookingsController>();
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: SingleChildScrollView(
        child: Obx((){
          final isSelected = controller.selectedFilter.value == label;
          return ChoiceChip(
            label: Text(label),
            selected:isSelected,
            onSelected: (selected) {
              controller.selectedFilter.value=label;
            },
            backgroundColor: Colors.white,
            selectedColor: const Color(0xFF0D47A1),
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF0D47A1),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: Color(0xFF0D47A1)),
            ),
          );
        }

        ),
      ),
    );
  }
}
