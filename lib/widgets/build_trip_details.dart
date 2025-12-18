import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';

import '../model/booking.dart';

class BuildTripDetails extends StatelessWidget {
  final Booking booking;
  const BuildTripDetails({super.key,required this.booking});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildDetailRow(
                icon: Icons.location_on,
                label: 'Booking Id ',
                value:booking.bookingId),
            const Divider(height: 20),
            _buildDetailRow(
                icon: Icons.location_on,
                label: 'From',
                value:booking.pickupLocation),
            const Divider(height: 20),
            _buildDetailRow(
                icon: Icons.flag,
                label: 'To',
                value: booking.dropoffLocation),
            const Divider(height: 20),
            _buildDetailRow(
                icon: Icons.calendar_today,
                label: 'Date',
                value: '12/11/2025 at 12:06'),
            const Divider(height: 20),
            _buildDetailRow(
              icon: Icons.currency_rupee,
              label: 'Total Amount',
              value: "₹${booking.price}",
            ),
            const Divider(height: 20),
            _buildDetailRow(
              icon: Icons.currency_rupee,
              label: 'Commission',
              value: "₹${booking.commission}",
            ),
            const Divider(height: 20),
            _buildDetailRow(
              icon: Icons.currency_rupee,
              label: 'Vehicle',
              value: booking.vehicleType,
            )
          ],
        ),
      ),
    );
  }
}
Widget _buildDetailRow(
    {required IconData icon, required String label, required String value}) {
  return Row(
    children: [
      Icon(icon, color: Colors.grey),
      const SizedBox(width: 16),
      Text(label, style: GoogleFonts.lato(fontSize: 16, color: Colors.grey)),
      const Spacer(),
      Text(
        value,
        style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ],
  );
}