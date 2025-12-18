import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BuildInfoCard extends StatelessWidget {
  final String title;
 final  List<Widget> children;

   const BuildInfoCard(
      { required this.title,required this.children,super.key}
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow:const [
           BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.lato(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.deepOrange,
            ),
          ),
          const SizedBox(height: 12),
          ...children
        ],
      ),
    );
  }
}

Widget _row(String label, String value) {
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

