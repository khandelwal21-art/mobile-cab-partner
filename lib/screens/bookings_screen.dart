import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/my_booking_controller.dart';
import '../service/auth_service.dart';
import 'booking_list/accepted_booking_list.dart';
import 'booking_list/user_booking_list.dart';

class BookingsScreen extends StatelessWidget {
  final MyBookingController controller = Get.find();
  final AuthService auth = Get.find();
  late final int userId;

  BookingsScreen({Key? key}) : super(key: key) {
    userId = auth.userId;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title:const Padding(
          padding:  EdgeInsets.symmetric(horizontal: 8.0),
          child:  Text('Bookings'),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFilterBar(),
            Expanded(
              child: Obx(() {
                if (controller.selectedBookingFilter.value == 'My Bookings') {
                  return UserBookingsList(userId: userId);
                } else if (controller.selectedBookingFilter.value == 'Accepted Bookings') {
                  return AcceptedBookingsList(userId: userId);
                } else {
                  return const Center(child: Text("Select a filter"));
                }
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterBar() {
    final filters = ['My Bookings', 'Accepted Bookings'];
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 25),
      child: Obx(() {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: filters.map((filter) {
              final isSelected = controller.selectedBookingFilter.value == filter;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(filter),
                  selected: isSelected,
                  selectedColor: const Color(0xFF0D47A1),
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF0D47A1),
                  ),
                  onSelected: (selected) {
                    if (selected) controller.changeFilter(filter);
                  },
                ),
              );
            }).toList(),
          ),
        );
      }),
    );
  }
}
