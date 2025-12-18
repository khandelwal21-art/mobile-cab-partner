import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobilecabpartnerr/controller/subscription_controller.dart';
import 'package:mobilecabpartnerr/routes/app_pages.dart';
import 'package:mobilecabpartnerr/service/auth_service.dart';
import '../model/booking.dart';
import '../model/vehicle.dart';
import '../service/all_booking_service.dart';

class AllBookingsController extends GetxController {
  //instantiate all booking service
  final AllBookingService bookingService = Get.find();
  final AuthService auth = Get.find();
  SubscriptionController get subscriptionController => Get.find<SubscriptionController>();
  var bookings = <Booking>[].obs;
  var filteredBookings = <Booking>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var selectedFilter = 'All'.obs;

  var cabs = <Vehicle>[].obs;

  //Text Editing controllers
  final bookingIdController = TextEditingController();
  final pickupLocationController = TextEditingController();
  final dropoffLocationController = TextEditingController();
  final dateController = TextEditingController();
  final timeController = TextEditingController();
  final dropTimeController = TextEditingController();
  final totalAmountController = TextEditingController();
  final commissionAmountController = TextEditingController();
  final tripTypeController = TextEditingController();
  final vehicleTypeController = TextEditingController();
  final PageController pageController = PageController(initialPage: 0);


  int selectedIndex = 0;

  int get userId => auth.userId;

  String get kycStatus => auth.kycStatus;

  @override
  void onInit() {
    super.onInit();
    print(userId);
    print(kycStatus);
    fetchBookings();
  }

  Future<void> fetchBookings() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      bookings.value = await bookingService.fetchAllBookings();
      filteredBookings.value = bookings;
    } catch (e) {
      errorMessage.value = e.toString();
      bookings.clear();
    } finally {
      isLoading.value = false;
    }
  }


  void changeFilter(String filter) {
    selectedFilter.value = filter;
    if (filter == 'All') {
      filteredBookings.value = bookings;
    } else if (filter == 'New Booking') {
      filteredBookings.value =
          bookings
              .where((b) => b.status.toLowerCase() == 'available')
              .toList();
    }
    else if (filter == 'Cabs Available') {
      fetchCabsAvailable();
    }
    else if(filter=='Booked Cab'){
      filteredBookings.value =
          bookings
              .where((b) => b.status.toLowerCase() == 'completed')
              .toList();
    }
  }

  void updateBookingStatus(String bookingId, String newStatus,) {
    int index = filteredBookings.indexWhere((b) => b.bookingId == bookingId);
    if (index != -1) {
      filteredBookings[index].status = newStatus;
      filteredBookings.refresh(); // 🔥 UI will auto update
    }
  }

  Future<void> addBooking() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      // Parse input fields here in controller
      final totalAmt = double.tryParse(totalAmountController.text.trim()) ??
          0.0;
      final commissionAmt = double.tryParse(
          commissionAmountController.text.trim()) ?? 0.0;

      final data = {
        "booking_id": bookingIdController.text,
        "pickup_location": pickupLocationController.text.trim(),
        "dropoff_location": dropoffLocationController.text.trim(),
        "price": totalAmt,
        "commission": commissionAmt,
        "driver_amount": (totalAmt - commissionAmt),
        "trip_type": tripTypeController.text.trim(),
        "vehicle_type": vehicleTypeController.text.trim(),
        "pickup_date": dateController.text.trim(),
        "pickup_time": timeController.text.trim(),
        "dropoff_date": dropTimeController.text.trim(),
        "user_id": userId,
        "booking_status": "Available"
      };
      await bookingService.createBooking(data);
      // Refresh bookings after adding new one
      await fetchBookings();
      Get.back();
      Get.toNamed(Routes.mainScreen);// close the AddBooking screen after success
      Get.snackbar('Success', 'Booking added successfully');
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> fetchCabsAvailable() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      cabs.value = await bookingService.fetchCabsAvailable();
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  bool get hasActiveSubscription {
    return subscriptionController.activeSubscription.isNotEmpty;
  }

  void checkSubscriptionBeforeAction() {
    if (!hasActiveSubscription) {
      Get.snackbar('Subscription Required', 'Please purchase a subscription to proceed');
      Get.offAllNamed(Routes.subscription);
    }
  }

  /// ✅ New method: fetch and return all bookings as a List<Booking>
  Future<List<Booking>> fetchAllBookings() async {
    try {
      final allBookings = await bookingService.fetchAllBookings();
      bookings.value = allBookings;
      filteredBookings.value = allBookings;
      return allBookings;
    } catch (e) {
      errorMessage.value = e.toString();
      return [];
    }
  }

}