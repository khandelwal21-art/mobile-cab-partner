part of 'app_pages.dart';

abstract class Routes {
  static const roleSelection = _Paths.roleSelection;
  static const login = _Paths.login;
  static const taxiDriverBookings = _Paths.taxiDriverBookings;
  static const taxiDriverAddBooking = _Paths.taxiDriverAddBooking;
  static const vehicleOwnerBookings = _Paths.vehicleOwnerBookings;
  static const vehicleOwnerBookingDetails = _Paths.vehicleOwnerBookingDetails;
  static const vehicleOwnerEnterVehicleDetails = _Paths.vehicleOwnerEnterVehicleDetails;
  static const kyc = _Paths.kyc;
  static const subscription = _Paths.subscription;
  static const otpScreen = _Paths.otpScreen ;
  static const addCabs = _Paths.addCabs;
  static const customerDetail = _Paths.customerDetail;
  static const mainScreen=_Paths.mainScreen;
  static const bookingScreen=_Paths.bookingScreen;
  static const transactionScreen=_Paths.transactionScreen;
  static const logout=_Paths.logout;
  static const vehicleDetailScreen=_Paths.vehicleDetailScreen;
  static const customerDetailScreen=_Paths.customerDetailScreen;


}

abstract class _Paths {
  static const roleSelection = '/role-selection';
  static const login = '/login';
  static const taxiDriverBookings = '/taxi-driver/bookings';
  static const taxiDriverAddBooking = '/taxi-driver/add-booking';
  static const vehicleOwnerBookings = '/vehicle-owner/bookings';
  static const vehicleOwnerBookingDetails = '/vehicle-owner/booking-details';
  static const vehicleOwnerEnterVehicleDetails = '/vehicle-owner/enter-vehicle-details';
  static const kyc = '/kyc';
  static const subscription = '/subscription';
  static const otpScreen = '/otpScreen';
  static const addCabs = '/addCabs';
  static const customerDetail = '/customer-detail-form';
  static const mainScreen='/main-screen';
  static const bookingScreen='/booking-screen';
  static const transactionScreen='/transactions';
  static const logout='/logout';
  static const vehicleDetailScreen='/vehicle-detail-screen';
  static const customerDetailScreen='/customer-detail-screen';

}
