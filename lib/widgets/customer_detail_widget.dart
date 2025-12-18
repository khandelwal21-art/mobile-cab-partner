import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomerDetailCardWidget extends StatelessWidget {
  final Map<String, dynamic> customerData;

  const CustomerDetailCardWidget({required this.customerData});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (customerData['customer_name'] != null)
              _buildDetailRow(
                icon: Icons.person,
                label: 'Customer Name',
                value: customerData['customer_name'],
              ),
            if (customerData['customer_name'] != null) const Divider(height: 20),

            if (customerData['phone'] != null)
              _buildDetailRow(
                icon: Icons.phone,
                label: 'Customer Phone',
                value: customerData['phone'],
              ),
            if (customerData['phone'] != null) const Divider(height: 20),

            if (customerData['location'] != null)
              _buildDetailRow(
                icon: Icons.location_on,
                label: 'Location',
                value: customerData['location'],
              ),
            if (customerData['location'] != null) const Divider(height: 20),

            if (customerData['driver_number'] != null)
              _buildDetailRow(
                icon: Icons.credit_card,
                label: 'Driver Number',
                value: customerData['driver_number'],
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
}
