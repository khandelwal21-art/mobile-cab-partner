import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/constants/my_string_constants.dart';

AppBar commonAppBar(String title, {bool showBack = true, List<Widget>? actions}) {
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    leading: showBack
        ? IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Get.back())
        : null,
    title: Text(title, style: GoogleFonts.lato(color: MyStringConstants.primaryColor, fontWeight: FontWeight.bold)),
    actions: actions,
  );
}

