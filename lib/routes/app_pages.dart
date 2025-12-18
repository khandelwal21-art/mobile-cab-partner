
import 'package:get/get.dart';
import 'package:mobilecabpartnerr/screens/auth/screens/logout.dart';
import 'package:mobilecabpartnerr/screens/bookings_screen.dart';
import 'package:mobilecabpartnerr/screens/main_screen.dart';
import 'package:mobilecabpartnerr/screens/transaction_screen.dart';
import 'package:mobilecabpartnerr/taxi_driver/build_customer_detail_form.dart';
import 'package:mobilecabpartnerr/taxi_driver/customer_detail_form.dart';
import '../kyc.dart';
import '../screens/add_cabs_screen.dart';
import '../screens/auth/screens/login_screen.dart';
import '../screens/auth/screens/otp_screen.dart';
import '../screens/role_selection_screen.dart';
import '../screens/subscription_screen.dart';
import '../taxi_driver/add_booking_screen.dart';
import '../taxi_driver/bookings.dart';
import '../vehicle_owner/build_vehicle_detail_screen.dart';
import '../vehicle_owner/enter_vehicle_detail_screen.dart';

part 'app_routes.dart';

class AppPages {
  static const initial = Routes.login;

  static final routes = [
    GetPage(
      name: _Paths.roleSelection,
      page: () => const RoleSelectionScreen(),
    ),
    GetPage(
      name: _Paths.login,
      page: () =>  const LoginScreen(),
    ),
    GetPage(
      name: _Paths.taxiDriverBookings,
      page: () =>  TaxiDriverBookingsScreen(),
    ),
    GetPage(
      name: _Paths.taxiDriverAddBooking,
      page: () => const AddBookingScreen(),
    ),
     GetPage(
       name: _Paths.addCabs,
       page: () =>  const AddCabRouteScreen(),
     ),
    GetPage(
      name: _Paths.mainScreen,
      page: () => const  MainScreen(),
    ),
    GetPage(
      name: _Paths.vehicleOwnerEnterVehicleDetails,
      page: () =>  EnterVehicleDetailsScreen(),
    ),
    GetPage(
      name: _Paths.kyc,
      page: () =>  KYC(),
    ),
    GetPage(
      name: _Paths.subscription,
      page: () => SubscriptionScreen(),
    ),
    GetPage(
      name: _Paths.otpScreen,
      page: () =>  OtpScreen(),
    ),
    GetPage(
      name: _Paths.customerDetail,
      page: () =>  const CustomerDetailForm(),
    ),
    GetPage(
      name: _Paths.bookingScreen,
      page: () =>  BookingsScreen(),
    ),
    GetPage(
      name: _Paths.transactionScreen,
      page: () =>  TransactionScreen(),
    ),
    GetPage(
      name: _Paths.logout,
      page: () =>  LogoutButton(),
    ),
    GetPage(
      name: Routes.vehicleDetailScreen,
      page: () => BuildVehicleDetailScreen(),
    ),
    GetPage(
      name: Routes.customerDetailScreen,
      page: () => BuildCustomerDetailScreen(),
    ),
  ];
}
