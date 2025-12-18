  import 'package:flutter/material.dart';
  import 'package:get/get.dart';
  import 'package:google_fonts/google_fonts.dart';
  import 'package:mobilecabpartnerr/kyc/widgets/build_header_card.dart';
  import 'package:mobilecabpartnerr/kyc/widgets/build_info_card.dart';
  import 'package:mobilecabpartnerr/kyc/widgets/row.dart';
  import '../config/drawer_menu.dart';
  import '../controller/kyc_controller.dart';
  import '../widgets/my_drawer.dart';

  class KycDetail extends StatefulWidget {
    final int userId;
    const KycDetail(
        {super.key,
          required this.userId});

    @override
    State<KycDetail> createState() => _KycDetailState();
  }

  class _KycDetailState extends State<KycDetail> {
    late final KycController controller;

    @override
    void initState() {
      super.initState();
      controller = Get.find<KycController>();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.fetchKycDetails(widget.userId);
      });    }
    @override
    Widget build(BuildContext context) {


      return Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),

        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final details = controller.kycData.value;

          if (details == null) {
            return const Center(child: Text("No KYC details found"));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                BuildHeaderCard(details),
                const SizedBox(height: 20),
                BuildInfoCard(title: "Personal Information",children :[
                  RowWidget(label: "Name",value:  details["name"]),
                  RowWidget(label: "Mobile",value:  details["mobile"]),
                  RowWidget(label: "City", value: details["city"]),
                  RowWidget(label: "Address",value:  details["address"]),
                  RowWidget(label: "Pin Code", value: details["pincode"]),
                ], ),
                const SizedBox(height: 20),
                BuildInfoCard(title: "Documents",children:  [
                  RowWidget(label: "PAN No", value:details["pan_no"]),
                  RowWidget(label: "Aadhaar No", value:details["adhar_no"]),
                ]),
                const SizedBox(height: 40),
              ],
            ),
          );
        }),
      );
    }
  }