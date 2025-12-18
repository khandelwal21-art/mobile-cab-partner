import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../model/vehicle_driver.dart';

class DetailCardWidget extends StatelessWidget {
  final VehicleDetail vehicleDetail;

  const DetailCardWidget({required this.vehicleDetail});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (vehicleDetail.driverName != null)
              _buildDetailRow(
                icon: Icons.person,
                label: 'Driver Name',
                value: vehicleDetail.driverName!,
              ),
            if (vehicleDetail.driverName != null) const Divider(height: 20),

            if (vehicleDetail.driverNumber != null)
              _buildDetailRow(
                icon: Icons.credit_card,
                label: 'Driver Number',
                value: vehicleDetail.driverNumber!,
              ),
            if (vehicleDetail.driverNumber != null) const Divider(height: 20),

            if (vehicleDetail.driverPhone != null)
              _buildDetailRow(
                icon: Icons.phone,
                label: 'Driver Phone',
                value: vehicleDetail.driverPhone!,
              ),
            if (vehicleDetail.driverPhone != null) const Divider(height: 20),

            if (vehicleDetail.gadiNumber != null)
              _buildDetailRow(
                icon: Icons.directions_car,
                label: 'Vehicle Number',
                value: vehicleDetail.gadiNumber!,
              ),
            if (vehicleDetail.gadiNumber != null) const Divider(height: 20),

            if (vehicleDetail.vehiclePhoto != null)
              _buildImageRow(
                icon: Icons.camera_alt,
                label: 'Vehicle Photo',
                imagePath: vehicleDetail.vehiclePhoto!,
              ),

            if (vehicleDetail.driverLicense != null)
              _buildImageRow(
                icon: Icons.document_scanner,
                label: 'Driver License',
                imagePath: vehicleDetail.driverLicense!,
              ),

            if (vehicleDetail.registrationCertificate != null)
              _buildImageRow(
                icon: Icons.assignment,
                label: 'Registration Certificate',
                imagePath: vehicleDetail.registrationCertificate!,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey),
        const SizedBox(width: 16),
        Text(
          label,
          style: GoogleFonts.lato(fontSize: 16, color: Colors.grey),
        ),
        const Spacer(),
        Text(
          value,
          style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildImageRow({
    required IconData icon,
    required String label,
    required String imagePath,
  }) {
    /// FINAL URL
    final String fullUrl =
        "https://mobilecabpartner.com/$imagePath";


    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.grey),
            const SizedBox(width: 16),
            Text(
              label,
              style: GoogleFonts.lato(fontSize: 16, color: Colors.grey),
            ),
            const Spacer(),
          ],
        ),
        const SizedBox(height: 8),

        /// NETWORK IMAGE
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            fullUrl,
            height: 120,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return SizedBox(
                height: 180,
                child: Center(child: CircularProgressIndicator()),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return SizedBox(
                height: 180,
                child: Center(
                  child: Text(
                    "Image failed to load",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
