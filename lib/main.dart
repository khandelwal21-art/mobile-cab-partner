import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/controller/customer_detail_controller.dart';
import 'package:mobilecabpartnerr/controller/enter_vehicle_detail_controller.dart';
import 'package:mobilecabpartnerr/controller/kyc_controller.dart';
import 'package:mobilecabpartnerr/controller/my_booking_controller.dart';
import 'package:mobilecabpartnerr/controller/subscription_controller.dart';
import 'package:mobilecabpartnerr/controller/transaction_controller.dart';
import 'package:mobilecabpartnerr/routes/app_pages.dart';
import 'package:mobilecabpartnerr/service/all_booking_service.dart';
import 'package:mobilecabpartnerr/service/auth_service.dart';
import 'package:mobilecabpartnerr/service/customer_detail_service.dart';
import 'package:mobilecabpartnerr/service/kyc_service.dart';
import 'package:mobilecabpartnerr/service/loginService.dart';
import 'package:mobilecabpartnerr/service/subscription_model_service.dart';
import 'package:mobilecabpartnerr/service/vehicle_detail_service.dart';
import 'package:mobilecabpartnerr/service/wallet_service.dart';
import 'controller/all_booking_controller.dart';
import 'controller/vehicle_controller.dart';
import 'controller/loginController.dart';
import 'controller/vehicle_detail_controller.dart';
import 'controller/wallet_controller.dart';
void main() async {


  WidgetsFlutterBinding.ensureInitialized();

  // initialize storage first
  await GetStorage.init();
  final box = GetStorage();
  final bool isLoggedIn = box.read('isLoggedIn') ?? false;

  // NOW put all controllers
  Get.put(BookingsController());
  Get.put(SubscriptionModelService());
  Get.put(AuthService());
  Get.put(LoginService());
  Get.put(AllBookingService());
  Get.put(WalletService());
  Get.put(WalletController());
  Get.put(SubscriptionController());
  Get.put(TransactionController());
  Get.put(KycService());
  Get.put(KycController());
  Get.put(AllBookingsController());
  Get.put(VehicleDetailService());
  Get.put(VehicleDetailController());
  Get.put(CustomerDetailService());
  Get.put(CustomerDetailController());
  Get.put(MyBookingController());
  Get.put(EnterVehicleDetailController());
  Get.put(LoginController());

  runApp(
    GetMaterialApp(
      title: "Jaipur Taxi Network",
      initialRoute: isLoggedIn ? Routes.mainScreen : Routes.login,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        textTheme: GoogleFonts.latoTextTheme(),
      ),
    ),
  );
}
