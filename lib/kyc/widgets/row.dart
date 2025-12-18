import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RowWidget extends StatelessWidget {
  final String label;
  final String value;

  const RowWidget({super.key,required this.value,required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
       children: [
          const  Icon(Icons.check_circle, color: Colors.deepOrange, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                text: "$label :  ",
                style: GoogleFonts.lato(
                  color: Colors.black87,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                children: [
                  TextSpan(
                    text: value,
                    style: GoogleFonts.lato(
                      fontWeight: FontWeight.normal,
                      color: Colors.grey[800],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
