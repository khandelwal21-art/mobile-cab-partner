
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/widgets/trip_time_line.dart';

class BuildBookingCard extends StatelessWidget {
  final  String status;
  final  Color statusColor;
  final String pickup;
  final String drop;
  final String date;
  final String commission;
  final String price;
  final String bookingId;
  final String? driverId;
  final String? currentUserId;

  const BuildBookingCard(
      {super.key,
        required this.status,
        required this.statusColor,
        required this.pickup,
        required this.drop,
        required this.date,
        required this.commission,
        required this.price,
        required this.bookingId,
        this.driverId,
        this.currentUserId

      }
      );

  Color _getCardColor(String status) {
    switch (status.toLowerCase()) {
      case 'request':
        return Colors.orange[50]!;   // example color for requested
      case 'completed':
        return Colors.grey[200]!;
      case 'available':
        return Colors.green[200]!;
      default:
        return Colors.white;
    }
  }

  @override
  Widget build(BuildContext context) {
    bool showTripStages = status.toLowerCase() == 'completed' && driverId == currentUserId;
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: _getCardColor(status),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status and Date Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor.withAlpha(25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: GoogleFonts.lato(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                    ),

                  ),

                ),

                Row(
                  children: [
                    Text(
                      'commission :',
                      style: GoogleFonts.lato(
                          color: status=='Available'?Colors.black: Colors.grey),
                    ),
                    SizedBox(width: 4,),
                    Text(
                      commission,
                      style: GoogleFonts.lato(
                          color: status=='Available'?Colors.black: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            // Pickup and Dropoff Row with icons
            Row(
              children: [
                const Column(
                  children: const [
                    Icon(Icons.circle, color: Colors.blue, size: 12),
                    SizedBox(height: 6),
                    SizedBox(
                      height: 20,
                      width: 1,
                      child: DecoratedBox(decoration: BoxDecoration(color: Colors.grey)),
                    ),
                    SizedBox(height: 6),
                    Icon(Icons.circle, color: Colors.red, size: 12),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(pickup,
                          style: GoogleFonts.lato(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 16),
                      Text(drop,
                          style: GoogleFonts.lato(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, size: 16, color: status=='Available'?Colors.black: Colors.grey),
              ],
            ),
            const SizedBox(height: 10),
            if (showTripStages)
              TripTimeLine(),
            const Divider(color: Colors.grey,),
            const SizedBox(height: 3),
            // Date and Commission Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.calendar_today, size: 16, color: status=='Available'?Colors.black: Colors.grey),
                    const SizedBox(width: 8),

                    Text(date, style: GoogleFonts.lato(color: status=='Available'?Colors.black: Colors.grey),),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.teal.withAlpha(25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    price,
                    style: GoogleFonts.lato(
                      color: Colors.teal,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
