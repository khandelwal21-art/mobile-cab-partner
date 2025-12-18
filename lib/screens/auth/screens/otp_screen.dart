import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/constants/my_string_constants.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../controller/loginController.dart';

class OtpScreen extends StatelessWidget {
   OtpScreen({super.key});
  TextEditingController textEditingController = TextEditingController();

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
        child: Card(
          elevation: 3,
          margin: const EdgeInsets.all(18.0),
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0,vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                //heading
                Text(
                  MyStringConstants.verifyOTP,
                  style: GoogleFonts.lato(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFFF7F50),
                  ),
                ),
            
                const SizedBox(height: 20),
                //number text field
            
                PinCodeTextField(
              appContext: context,
              length: 4, // Number of boxes
              controller: textEditingController,
              keyboardType: TextInputType.number,
              animationType: AnimationType.fade,
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(5),
                fieldHeight: 50,
                fieldWidth: 50,
                activeFillColor: Colors.white,
                selectedFillColor: Colors.grey.shade200,
                inactiveFillColor: Colors.white,
                selectedColor: Colors.orange,
                inactiveColor: Colors.grey,
              ),
              animationDuration: const Duration(milliseconds: 300),
              enableActiveFill: true,
              onCompleted: (value) {
                print("Completed: $value"); // when all 4 digits are entered
              },
            ),
                const SizedBox(height: 20),
                //login btn
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final enteredOtp=textEditingController.text.trim();
                      if(enteredOtp.length < 4){
                        Get.snackbar(MyStringConstants.errorText, MyStringConstants.oTPErrorText);
                        return;
                      }
                     controller.loginCheck(enteredOtp);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF7F50),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child:  Text(
                      MyStringConstants.sendOTP,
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
      ),
    );
  }
}
