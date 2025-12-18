import 'package:get/get.dart';


import '../model/booking.dart';
import '../service/booking_service.dart';

class BookingsController extends GetxController {
  var bookings = <Booking>[].obs;
  final RxString isSelected='All'.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBookings();
  }
  void fetchBookings() {
  }
}
