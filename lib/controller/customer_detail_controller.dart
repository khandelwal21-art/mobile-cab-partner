import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobilecabpartnerr/controller/all_booking_controller.dart';
  import 'package:mobilecabpartnerr/controller/wallet_controller.dart';
    import 'package:mobilecabpartnerr/routes/app_pages.dart';
import 'package:mobilecabpartnerr/screens/booking_list/test_screen.dart';
  import 'package:mobilecabpartnerr/service/all_booking_service.dart';
    import 'package:mobilecabpartnerr/service/customer_detail_service.dart';
  import 'package:mobilecabpartnerr/service/wallet_service.dart';

    class CustomerDetailController extends GetxController{
      final CustomerDetailService _service=Get.find();
      final AllBookingService bookingService =Get.find();
      final AllBookingsController controller =Get.find();
      final WalletService walletService =Get.find();
      final WalletController walletController =Get.find();
      RxString customerPhone = ''.obs;
      RxBool isLoading = false.obs;
      final TextEditingController bookingIdController=TextEditingController();
    final TextEditingController customerNameController=TextEditingController();
    final TextEditingController driverNumberController=TextEditingController();
    final TextEditingController customerPhoneController=TextEditingController();
    final TextEditingController locationController=TextEditingController();

      Future<void> submitCustomerDetails(String bookingId) async {
        if (isLoading.value) return;
        isLoading.value = true;

        try {
          // 1️⃣ Submit customer details
          final response = await _service.submitCustomerDetails(
            bookingId: bookingId,
            driverNumber: "ABCDEF",
            customerName: customerNameController.text.trim(),
            phone: customerPhoneController.text.trim(),
            location: locationController.text.trim(),
          );

          // 2️⃣ Safe extraction of sender phone
          final senderPhone =
              response['data']?['sender_phone'] ??
                  response['sender_phone'] ??
                  "";

          if (senderPhone.isEmpty) {
            throw Exception("Sender phone not found in API response");
          }

          customerPhone.value = senderPhone;
          // 4️⃣ SUCCESS MESSAGE
          Get.snackbar(
            "Success",
            "Customer details submitted.",
            snackPosition: SnackPosition.BOTTOM,
          );


          controller.fetchBookings();

          // 5️⃣ GO BACK TO MAIN SCREEN
          Get.offAllNamed(Routes.mainScreen);
        }

        catch (e) {
          Get.snackbar("Error", e.toString());
        }

        finally {
          isLoading.value = false;
        }
        //   // 3️⃣ Get booking details
        //   final allBookings = await bookingService.fetchAllBookings();
        //   final booking = allBookings.firstWhere(
        //         (b) => b.bookingId == bookingId,
        //     orElse: () => throw Exception("Booking not found"),
        //   );
        //
        //   final commission = booking.commission;
        //   final driverId = int.tryParse(booking.driverId ?? "") ?? 0;
        //   final creatorId = int.tryParse(booking.userId ?? "") ?? 0;
        //
        //   // 4️⃣ Get balances
        //   final driverBalance =
        //   await walletController.getWalletBalance(driverId);
        //
        //   // 🛑 ONLY DRIVER IS CHECKED FOR SUFFICIENT BALANCE
        //   if (driverBalance < commission) {
        //     Get.snackbar(
        //       "Insufficient Balance",
        //       "Your balance is less than the commission. Please add money.",
        //       snackPosition: SnackPosition.BOTTOM,
        //       backgroundColor: Colors.red,
        //       colorText: Colors.white,
        //     );
        //
        //     isLoading.value = false;
        //     Get.to(() => WalletTestScreen());
        //     return;
        //   }
        //
        //   // 5️⃣ Calculate new balances
        //   final newDriverBalance = driverBalance - commission;
        //   final creatorBalance =
        //   await walletController.getWalletBalance(creatorId);
        //   final newCreatorBalance = creatorBalance + commission;
        //
        //   // 6️⃣ Deduct from driver
        //   await walletService.addTransaction({
        //     "booking_id": bookingId,
        //     "user_id": driverId,
        //     "description": "Commission deducted for booking $bookingId",
        //     "credit": "0",
        //     "debit": commission.toString(),
        //     "balance": newDriverBalance.toString(),
        //   });
        //
        //   // 7️⃣ Add to creator
        //   await walletService.addTransaction({
        //     "booking_id": bookingId,
        //     "user_id": creatorId,
        //     "description": "Commission for booking $bookingId",
        //     "credit": commission.toString(),
        //     "debit": "0",
        //     "balance": newCreatorBalance.toString(),
        //   });
        //
        //   // 8️⃣ Success
        //   Get.snackbar("Success", "Customer details submitted successfully");
        //   Get.offAllNamed(Routes.mainScreen);
        //
        // } catch (e) {
        //   Get.snackbar("Error", e.toString());
        // } finally {
        //   isLoading.value = false;
        // }
      }


      RxMap<String, dynamic> customerData = <String, dynamic>{}.obs;


      /// Fetch customer details from API
      Future<void> fetchCustomerDetails(String bookingId) async {
      if (isLoading.value) return;
      isLoading.value = true;

      try {
      final data = await _service.fetchCustomerDetail(bookingId);
      customerData.value = data;

      Get.snackbar(
      'Success',
      'Customer details fetched successfully',
      snackPosition: SnackPosition.BOTTOM,
      );
      } catch (e) {
      Get.snackbar(
      'Error',
      e.toString(),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      );
      } finally {
      isLoading.value = false;
      }
      }
      }