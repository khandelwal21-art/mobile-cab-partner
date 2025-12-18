import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilecabpartnerr/routes/app_pages.dart';

class CustomerReviewScreen extends StatefulWidget {
  // final String driverName;
  // final String tripSummary;

  const CustomerReviewScreen({
    super.key,
    // required this.driverName,
    // required this.tripSummary,
  });

  @override
  State<CustomerReviewScreen> createState() => _CustomerReviewScreenState();
}

class _CustomerReviewScreenState extends State<CustomerReviewScreen> {
  int rating = 0;
  final TextEditingController commentController = TextEditingController();

  Widget _buildStar(int index) {
    return IconButton(
      icon: Icon(
        index < rating ? Icons.star : Icons.star_border,
        color: Colors.orange,
        size: 32,
      ),
      onPressed: () => setState(() => rating = index + 1),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Review Your Trip', style: GoogleFonts.lato()),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: Colors.grey[100],
      body: Center(
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          margin: const EdgeInsets.all(20),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('How was your ride with', style: GoogleFonts.lato(fontSize: 18)),
                Text("raj sharma",
                    style: GoogleFonts.lato(fontWeight: FontWeight.bold, fontSize: 20)),
                const SizedBox(height: 6),
                Text("from jaipur to kota", style: GoogleFonts.lato(color: Colors.grey[600], fontSize: 14)),
                const SizedBox(height: 18),
                // Star rating row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) => _buildStar(index)),
                ),
                const SizedBox(height: 14),
                // Comment field
                TextField(
                  controller: commentController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'Add your comments...',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                ),
                const SizedBox(height: 18),
                // Submit button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: rating > 0
                        ? () {
                      // Handle submission logic
                      final review = {
                        'rating': rating,
                        'comment': commentController.text,
                      };
                      // You can send `review` to backend or controller here
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Thanks!'),
                          content: const Text('Your review has been submitted.'),
                          actions: [
                            TextButton(onPressed: () {
                              Navigator.of(context).pop(); // Close the dialog
                              Get.toNamed(Routes.mainScreen);
                            }, child: const Text('OK'))
                          ],
                        ),
                      );
                    }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF7F50),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text('Submit Review', style: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.bold)),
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
