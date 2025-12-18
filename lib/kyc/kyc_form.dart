import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobilecabpartnerr/routes/app_pages.dart';
import 'package:mobilecabpartnerr/service/auth_service.dart';
import '../controller/kyc_controller.dart';

class KYCForm extends StatelessWidget {
  final AuthService auth = Get.find<AuthService>();
  final KycController controller=Get.find();
  late final int userId ;

  //constructor
  KYCForm({super.key}) {
    userId = auth.userId;     // ✔ Correct
    print("KYCForm userId = $userId");
  }
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();
  // All required image/file pickers
  Future<void> _pickImage(int type) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      switch (type) {
        case 0:
          controller.setPanFrontImage(File(image.path)); break;
        case 1:
          controller.setAadhaarFrontImage(File(image.path)); break;
        case 2:
          controller.setAadhaarBackImage(File(image.path)); break;
        case 3:
          controller.setProfileImage(File(image.path)); break;
        case 4:
          controller.setPanBackImage(File(image.path)); break;
      }
    }
  }

  Widget _buildTextField(
      String label,
      TextEditingController controller,
      IconData icon,
      {bool isNumeric = false, int? length}) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        labelText: label,
        labelStyle: GoogleFonts.lato(color: Colors.grey[500]),
        prefixIcon: Icon(icon, color: const Color(0xFFFF7F50)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF0D47A1)),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Please enter $label';
        if (length != null && value.length != length) return '$label must be $length characters long';
        return null;
      },
      style: const TextStyle(),
    );
  }

  Widget _buildImagePicker(String label, Rx<File?> fileRx, int type) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.lato(color: Colors.grey[600])),
        const SizedBox(height: 20),
        Obx(() {
          File? file = fileRx.value;
          return GestureDetector(
            onTap: () => _pickImage(type),
            child: Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white38),
              ),
              child: Center(
                child: file == null
                    ? Icon(Icons.upload_file, color: const Color(0xFFFF7F50), size: 40)
                    : ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(file, fit: BoxFit.cover, width: double.infinity),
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
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField('Name', controller.nameController, Icons.person),
              const SizedBox(height: 20),
              _buildTextField('Mobile', controller.mobileController, Icons.phone, isNumeric: true, length: 10),
              const SizedBox(height: 20),
              _buildTextField('City', controller.cityController, Icons.location_city),
              const SizedBox(height: 20),
              _buildTextField('Address', controller.addressController, Icons.home),
              const SizedBox(height: 20),
              _buildTextField('Pin Code', controller.pinController, Icons.pin, isNumeric: true, length: 6),
              const SizedBox(height: 20),
              _buildTextField('PAN No', controller.panNoController, Icons.credit_card, length: 10),
              const SizedBox(height: 20),
              _buildTextField('Aadhaar No', controller.aadhaarNoController, Icons.fingerprint, isNumeric: true, length: 12),
              const SizedBox(height: 20),
              _buildImagePicker('Upload PAN Front Image', controller.panFrontImage, 0),
              const SizedBox(height: 20),
              _buildImagePicker('Upload PAN Back Image', controller.panBackImage, 4),
              const SizedBox(height: 20),
              _buildImagePicker('Upload Aadhaar Front', controller.aadhaarFrontImage, 1),
              const SizedBox(height: 20),
              _buildImagePicker('Upload Aadhaar Back', controller.aadhaarBackImage, 2),
              const SizedBox(height: 20),
              _buildImagePicker('Upload Profile Image', controller.profileImage, 3),

              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: Obx(() => ElevatedButton(
                    onPressed: () async {
                      print('UserId at KYC submit: $userId');

                      if(userId <= 0){
                        Get.snackbar('Error', 'User is not logged in or invalid ID');
                        return;
                      }

                      if (_formKey.currentState!.validate()) {
                        await controller.submitKyc(userId);
                        Get.toNamed(Routes.subscription);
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
                    'Submit KYC',
                    style: GoogleFonts.lato(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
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
