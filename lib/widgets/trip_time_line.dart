import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;

import '../screens/customer_review_screen.dart';

class TripTimeLine extends StatefulWidget {
  @override
  State<TripTimeLine> createState() => _TripTimeLineState();
}

class _TripTimeLineState extends State<TripTimeLine> {
  final List<String> stages = ["Reach", "Start", "End"];

  final List<Color> stageColors = [Colors.blue, Colors.green, Colors.red];

  final List<IconData> stageIcons = [
    Icons.location_searching,
    Icons.flag,
    Icons.location_on
  ];

  List<bool> stageCompleted = [false, false, false];

  void _sendWhatsAppMessage(String message) async {
    final url = 'https://web.cloudwhatsapp.com/wapp/api/send?apikey=904307cd091d4d77b96c4af3f0e24e98&mobile=6378603443&msg=$message';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        Get.snackbar('Success','WhatsApp message sent successfully' );
        print('WhatsApp message sent successfully');
      } else {
        Get.snackbar('Failure','Failed to send WhatsApp message: ${response.statusCode}' );
        print('Failed to send WhatsApp message: ${response.statusCode}');
      }
    } catch (e) {
      print('Error sending WhatsApp message: $e');
    }
  }

  void _updateStage(int index) {
    setState(() {
      stageCompleted[index] = true;
    });

    String message = "";
    switch (index) {
      case 0:
        message = "Driver has reached the pickup location.";
        break;
      case 1:
        message = "Driver has started the trip.";
        break;
      case 2:
        message = "Driver has ended the trip.";
        break;
    }

    _sendWhatsAppMessage(message);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(stages.length * 2 - 1, (index)
      {
        if (index.isOdd) {
          // Connector line
          return Expanded(
            child: Container(
              height: 2,
              color: Colors.grey[300],
            ),
          );
        }
        else {
          // Stage circle with icon and label
          final stageIndex = index ~/ 2;
          final isEnd = stages[stageIndex] == "End";
          Widget content= Column(
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: stageCompleted[stageIndex]
                      ? stageColors[stageIndex].withOpacity(0.2)
                      : Colors.grey.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(stageIcons[stageIndex],
                    color: stageCompleted[stageIndex]
                        ? stageColors[stageIndex]
                        : Colors.grey,
                    size: 20),
              ),
              const SizedBox(height: 6),
              Text(
                stages[stageIndex],
                style: GoogleFonts.lato(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: stageCompleted[stageIndex]
                      ? stageColors[stageIndex]
                      : Colors.grey,                ),
              )
            ],
          );
          if (isEnd) {
            content = GestureDetector(
              onTap: () {
                 Get.to(() => const CustomerReviewScreen());
              },
              child: content,
            );
          }else {
            content = GestureDetector(
              onTap: () {
                _updateStage(stageIndex);
              },
              child: content,
            );
          }
          return content;

        }

      }
      ),
    );
  }
}
