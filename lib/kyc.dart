import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/controller/kyc_controller.dart';
import 'package:mobilecabpartnerr/service/auth_service.dart';
import 'package:mobilecabpartnerr/widgets/my_drawer.dart';
import 'config/drawer_menu.dart';
import 'kyc/kyc_detail.dart';
import 'kyc/kyc_form.dart';

class KYC extends StatelessWidget {
  final AuthService auth = Get.find<AuthService>();
  final KycController kycController = Get.find<KycController>();

  late final int userId;

  KYC({super.key}) {
    userId = auth.userId;
  }

  @override
  Widget build(BuildContext context) {
    final String kycStatus = auth.kycStatus;
    final menu = menuItems['taxi_owner'] ?? [];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          "KYC ",
          style: GoogleFonts.lato(
            color: Colors.deepOrange,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      drawer: MyDrawer(menuItems: menu, name: kycController.kycPersonName.value),
      body: kycStatus.toLowerCase() == "completed"
          ? KycDetail(userId: userId)
          : KYCForm(),
    );
  }
}
