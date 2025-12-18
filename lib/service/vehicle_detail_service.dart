import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../model/vehicle_driver.dart';

class VehicleDetailService extends GetxService {
  final String baseUrl = "https://mobilecabpartner.com/api/fetch_driver_detail";

  Future<VehicleDetail> getVehicleDetail(String bookingId) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      body: {
        'booking_id': bookingId,
      },
    );

    print(response.body);
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return VehicleDetail.fromJson(json['data']);
    } else {
      throw Exception('Failed to load vehicle detail');
    }
  }

  Future<bool> updateBookingStatus(String bookingId, String status) async {
    final url = "https://mobilecabpartner.com/api/update_booking_status";

    final response = await http.post(
      Uri.parse(url),
      body: {
        "booking_id": bookingId,
        "status": status, // request / cancelled
      },
    );

    print("Status Change Response: ${response.body}");

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return json["status"] == true;
    } else {
      return false;
    }
  }

}
