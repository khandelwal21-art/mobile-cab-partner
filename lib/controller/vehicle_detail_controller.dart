import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobilecabpartnerr/controller/all_booking_controller.dart';
import 'package:mobilecabpartnerr/controller/transaction_controller.dart';
import 'package:mobilecabpartnerr/controller/wallet_controller.dart';
  import '../model/vehicle_driver.dart';
  import '../service/vehicle_detail_service.dart';

  class VehicleDetailController extends GetxController {

     final VehicleDetailService _service = Get.find();
     final WalletController walletController=Get.find();
     final AllBookingsController bookingController=Get.find();
     RxBool isLoading = false.obs;
     Rx<VehicleDetail?> vehicleDetail = Rx<VehicleDetail?>(null);

     Future<void> fetchVehicleDetail(String bookingId) async {
       try {
         final result = await _service.getVehicleDetail(bookingId);
         vehicleDetail.value = result;
       } catch (e) {
         Get.snackbar('Error', e.toString());
       }
     }

     Future<void> changeBookingStatus(String bookingId, String status) async {
       try {
         bool success = await _service.updateBookingStatus(bookingId, status);

         if (success) {
           Get.snackbar("Success", "Status updated to $status");
         } else {
           Get.snackbar("Failed", "Could not update booking status");
         }
       } catch (e) {
         Get.snackbar("Error", e.toString());
       }
     }

     Future<void> verifyBooking(String bookingId) async {
       if (isLoading.value) return;
       isLoading.value = true;

       try {
        Get.dialog(const Center(child: CircularProgressIndicator(),),barrierDismissible: false);
         // 1️⃣ Get the booking
         final allBookings = await bookingController.fetchAllBookings();
         final booking = allBookings.firstWhere(
               (b) => b.bookingId == bookingId,
           orElse: () => throw Exception("Booking not found"),
         );
        print("📌 DRIVER ID => ${booking.driverId}");
        print("📌 CREATOR ID => ${booking.userId}");
        print("📌 COMMISSION => ${booking.commission}");

        // Validate driverId
        if (booking.driverId == null || booking.driverId!.isEmpty) {
          Get.back();
          Get.snackbar("Error", "Driver ID is missing in booking");
          return;
        }

        final commission = booking.commission;
        final driverId = int.parse(booking.driverId!);
        final creatorId = int.tryParse(booking.userId) ?? 0;

         // 2️⃣ Deduct commission from driver
         final driverBalance = await walletController.getWalletBalance(driverId);
        final creatorBalance = await walletController.getWalletBalance(creatorId);

        final newDriverBalance = driverBalance - commission;
        final newCreatorBalance = creatorBalance + commission;
         await walletController.addTransaction({
           "booking_id": bookingId,
           "user_id": driverId,
           "description": "Commission deducted for booking $bookingId",
           "credit": "0",
           "debit": commission.toString(),
           "balance": newDriverBalance.toString(),
         }, autoRefresh: false);
        // 3️⃣ Add commission to creator

         await walletController.addTransaction({
           "booking_id": bookingId,
           "user_id": creatorId,
           "description": "Commission for booking $bookingId",
           "credit": commission.toString(),
           "debit": "0",
           "balance": newCreatorBalance.toString(),
         }, autoRefresh: false);
        await walletController.loadWallet();
        await walletController.loadWalletByUserId(driverId); // driver


        // 4️⃣ Update booking status to 'request'
         bool success = await _service.updateBookingStatus(bookingId, "request");
        // 5. Refresh all bookings ONLY after status update
        await bookingController.fetchBookings();
        // 6. Close dialog only now
        Get.back();

// 7. Navigate AFTER everything finished
         Get.offAllNamed('/mainScreen');
//          if (success) {
//            Get.snackbar("Success", "Booking verified and commission processed successfully");
//            final walletController = Get.find<WalletController>();
//            await walletController.loadWallet();
//            Get.find<TransactionController>().loadTransactions();
//            bookingController.fetchBookings();
// // refresh bookings
//            Get.offAllNamed('/mainScreen');
//          } else {
//            Get.snackbar("Failed", "Could not update booking status");
//          }

       } catch (e) {
         Get.snackbar("Error", e.toString());
       } finally {
         isLoading.value = false;
       }
     }

  }
