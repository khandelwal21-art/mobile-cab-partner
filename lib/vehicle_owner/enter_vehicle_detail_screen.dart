import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/service/auth_service.dart';
import '../controller/enter_vehicle_detail_controller.dart';
import '../widgets/buildTextField.dart';

class EnterVehicleDetailsScreen extends StatelessWidget {
  final AuthService auth=Get.find();

  late final int userId;
  late final String kyc;
   EnterVehicleDetailsScreen({super.key}){
      userId = auth.userId;
      kyc = auth.kycStatus;
  }
  final _formKey = GlobalKey<FormState>();

   //controller
  final EnterVehicleDetailController controller = Get.put(EnterVehicleDetailController());

  Widget _buildFileUploadField(String label, Rx<File?> rxFile, VoidCallback pickFile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Obx(() {
          File? file = rxFile.value;
          return GestureDetector(
            onTap: pickFile,
            child: Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Center(
                child: file == null
                    ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.cloud_upload_outlined, size: 40, color: Colors.grey),
                    const SizedBox(height: 10),
                    Text('Click to upload', style: GoogleFonts.lato(color: Colors.grey)),
                  ],
                )
                    : ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: file.path.endsWith('.jpg') ||
                      file.path.endsWith('.png') ||
                      file.path.endsWith('.jpeg')
                      ? Image.file(file, fit: BoxFit.cover, width: double.infinity)
                      : Text(file.path.split('/').last,
                      style: GoogleFonts.lato(fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final arguments = Get.arguments as Map<String, dynamic>?;
    final rawBookingId  = arguments?['booking_id'];
    final bookingId = rawBookingId?.toString();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Enter Booking Details',
          style: GoogleFonts.lato(
            color: const Color(0xFFFF7F50),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BuildTextField(label:'Driver Name', hint: 'Enter full name', controller:controller.driverNameController ,),
              const SizedBox(height: 20),
              BuildTextField(label:'Driver Phone Number',hint: 'Enter phone number', controller: controller.driverPhoneController, keyboardType: TextInputType.phone),
              const SizedBox(height: 20),
              BuildTextField(label:'Vehicle Number',hint: 'Enter vehicle number',controller: controller.gadiNumberController),
              const SizedBox(height: 20),
              Text(
                'Documents',
                style: GoogleFonts.lato(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFFF7F50),
                ),
              ),
              const SizedBox(height: 20),
              _buildFileUploadField('Upload Driving License', controller.driverLicense, () => controller.pickImage(1)),
              const SizedBox(height: 20),
              _buildFileUploadField('Upload RC', controller.registrationCertificate, () => controller.pickImage(2)),
              const SizedBox(height: 20),
              _buildFileUploadField('Upload Vehicle Photo', controller.vehiclePhoto, () => controller.pickImage(0)),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: Obx(() =>
                    ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : () {
                    if (_formKey.currentState!.validate() &&
                        controller.driverLicense.value != null &&
                        controller.registrationCertificate.value != null &&
                        controller.vehiclePhoto.value != null) {
                      if (bookingId == null || bookingId.isEmpty) {
                        // show error or fallback logic
                        Get.snackbar('Error', 'Booking ID not found.');
                        return;
                      }
                      controller.submitDriverDetails(userId,bookingId);
                    } else {
                      Get.snackbar('Error', 'Please fill all fields and upload all documents');
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF7F50),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                    'Accept Booking',
                    style: GoogleFonts.lato(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
