import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/constants/my_string_constants.dart';
import 'package:mobilecabpartnerr/controller/loginController.dart';
import 'package:mobilecabpartnerr/routes/app_pages.dart';

import '../../../widgets/buildTextField.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller=Get.find();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              //heading
              Text(
                MyStringConstants.loginHeadingText,
                style: GoogleFonts.lato(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFFF7F50),
                ),
              ),
              const SizedBox(height: 10),
              //subheading
              Text(
                MyStringConstants.loginSubHeadingText,
                style: GoogleFonts.lato(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 50),
              //number text field
              BuildTextField(label:MyStringConstants.numberText , hint: MyStringConstants.hintNumberText,controller: controller.numberController,),
              const SizedBox(height: 40),

              //login btn
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    controller.loginWithPhone(controller.numberController.text);
                   Get.toNamed(Routes.otpScreen);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF7F50),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    MyStringConstants.loginText,
                    style: GoogleFonts.lato(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white
                    ),
                  ),
                ),
              ),




            ],
          ),
        ),
      ),
    );
  }


}
