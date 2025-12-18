import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/routes/app_pages.dart';

import '../controller/all_booking_controller.dart';
import '../controller/loginController.dart';
import '../model/booking.dart';
import '../widgets/build_trip_details.dart';

final LoginController loginController=Get.find();

class BuildAcceptBookingScreen extends StatelessWidget {
   BuildAcceptBookingScreen({super.key});

  final Booking booking = Get.arguments as Booking;

   late String bookingId = booking.bookingId;

   final AllBookingsController controller = Get.find<AllBookingsController>();
   @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0,vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(onPressed:(){
              Get.back();
            }, icon: const Icon(Icons.arrow_back,color: Colors.black,size: 22,)),
            const SizedBox(height: 20),

            BuildTripDetails(booking: booking,),
            const SizedBox(height: 30),

            _buildCustomerDetailsLocked(),
            const SizedBox(height: 30),

            //accept btn
            ElevatedButton(
              onPressed: () {
                  Get.toNamed(Routes.vehicleOwnerEnterVehicleDetails,
                      arguments: {'booking_id': booking.bookingId});
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF7F50),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Accept Booking',
                style: GoogleFonts.lato(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

   Widget _buildCustomerDetailsLocked() {
     return Card(
       elevation: 2,
       color: Colors.grey[100],
       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
       child: Padding(
         padding: const EdgeInsets.all(32.0),
         child: Center(
           child: Column(
             children: [
               const Icon(Icons.lock, size: 40, color: Colors.orange),
               const SizedBox(height: 16),
               Text(
                 'Customer Details Locked',
                 style: GoogleFonts.lato(
                     fontSize: 18,
                     fontWeight: FontWeight.bold,
                     color: Colors.black87),
               ),
               const SizedBox(height: 8),
               Text(
                 'Accept this booking to view customer contact information',
                 textAlign: TextAlign.center,
                style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[600]),
               ),
             ],
           ),
         ),
       ),
     );
   }

}