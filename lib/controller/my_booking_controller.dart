import 'package:get/get.dart';

class MyBookingController extends GetxController{

  var selectedBookingFilter = 'My Bookings'.obs;

  void changeFilter(String filter) {
    selectedBookingFilter.value = filter;

  }
}