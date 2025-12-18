import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/kyc/widgets/build_info_card.dart';
import 'package:mobilecabpartnerr/kyc/widgets/row.dart';
import 'package:mobilecabpartnerr/service/auth_service.dart';
import '../controller/kyc_controller.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final AuthService auth;
  late final KycController controller;
  Map<String, dynamic>? cachedDetails;

  @override
  void initState() {
    super.initState();
    auth = Get.find<AuthService>();
    controller = Get.find<KycController>();
    // Show cached data if available for this user
    cachedDetails = controller.kycData.value;
    // Fetch KYC details for logged-in user
    controller.fetchKycDetails(auth.userId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                final details = controller.kycData.value;
                if (details == null) {
                  return const Center(child: Text("No details found"));
                }

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      BuildHeaderCard(details),
                      const SizedBox(height: 40),
                      BuildInfoCard(
                        title: "Personal Information",
                        children: [
                          RowWidget(label: "Name", value: details["name"]),
                          RowWidget(label: "Mobile", value: details["mobile"]),
                          RowWidget(label: "City", value: details["city"]),
                          RowWidget(label: "Address", value: details["address"]),
                          RowWidget(label: "Pin Code", value: details["pincode"]),
                        ],
                      ),
                      const SizedBox(height: 20),
                      BuildInfoCard(
                        title: "Documents",
                        children: [
                          RowWidget(label: "PAN No", value: details["pan_no"]),
                          RowWidget(label: "Aadhaar No", value: details["adhar_no"]),
                        ],
                      ),
                    ],
                  ),
                );
              }),
            ),
            // Logout button at the end
          ],
        ),
      ),
    );
  }
}

class BuildHeaderCard extends StatelessWidget {
  final Map<String, dynamic> details;

  const BuildHeaderCard(this.details, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF8A65), Color(0xFFE65100)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.deepOrange.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 38,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, size: 40, color: Colors.deepOrange),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  details["name"] ?? "",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
