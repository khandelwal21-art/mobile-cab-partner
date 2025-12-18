import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BuildVehicleCard extends StatelessWidget {
  final  String imageUrl;
  final  String name;
  final String description;
  final String onewayFare;
  final String roundFare;



 const BuildVehicleCard(
      {super.key,
    required this.imageUrl,
    required this.name,
    required this.description,
    required this.onewayFare,
    required this.roundFare,

   });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.yellow[100],
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Vehicle Name
            Text(
              name,
              style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            // Vehicle Image and Description Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    imageUrl,
                    height: 90,
                    width: 120,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.car_rental, size: 90),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    description.isNotEmpty ? description : 'No description available',
                    style: GoogleFonts.lato(fontSize: 14, color: Colors.grey[700]),
                  ),
                )
              ],
            ),
            // Fare Information


          ],
        ),
      ),
    );  }
}
