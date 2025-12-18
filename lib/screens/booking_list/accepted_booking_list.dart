import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/all_booking_controller.dart';
import '../../widgets/build_booking_card.dart';

class AcceptedBookingsList extends StatelessWidget {
  final int userId;
  final AllBookingsController controller = Get.find();

  AcceptedBookingsList({Key? key, required this.userId}) : super(key: key);

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'request':
        return Colors.orangeAccent;
      default:
        return Colors.black;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final acceptedBookings = controller.bookings
          .where((b) => b.driverId != null && b.driverId.toString() == userId.toString())
          .toList();

      if (acceptedBookings.isEmpty) {
        return const Center(child: Text('No accepted bookings found'));
      }

      return ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: acceptedBookings.length,
        itemBuilder: (context, index) {
          final booking = acceptedBookings[index];

          return   Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (booking.bookingStatus?.toLowerCase() == 'request')
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: Text(
                      'Booking is on request. Admin permission required.',
                      style: TextStyle(
                        color: Colors.orangeAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                BuildBookingCard(
                  status: booking.bookingStatus ?? '',
                  statusColor: _getStatusColor(booking.status),
                  pickup: booking.pickupLocation,
                  drop: booking.dropoffLocation,
                  date: '${booking.pickupDate} • ${booking.pickupTime}',
                  price: '₹ ${booking.price}',
                  commission: '₹ ${booking.commission}',
                  bookingId: booking.bookingId,
                ),
              ],
            ),
          );
        },
      );
    });
  }
}
