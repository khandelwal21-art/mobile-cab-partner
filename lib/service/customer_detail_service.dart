import 'dart:convert';
import 'package:http/http.dart' as http;

class CustomerDetailService {

  static const String baseUrl = "https://mobilecabpartner.com/api";

  Future submitCustomerDetails({
    required String bookingId,
    required String driverNumber,
    required String customerName,
    required String phone,
    required String location,
  }) async {

    final url = Uri.parse("$baseUrl/sender_booking");

    final body = {
      "booking_id": bookingId,
      "driver_number": driverNumber,
      "customer_name": customerName,
      "phone": phone,
      "location": location
    };

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to send details: ${response.body}");
    }

    final data = jsonDecode(response.body);
    if (data["status"]?.toString().toLowerCase() != "success") {
      throw Exception(data["message"] ?? "Unknown error");
    }

    return data;
  }
  /// Fetch customer details by booking ID
  Future<Map<String, dynamic>> fetchCustomerDetail(String bookingId) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/fetch_customer_detail'),
        body: {'booking_id': bookingId},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == true) {
          return data['data'] ?? {};
        } else {
          throw Exception(data['message'] ?? 'Failed to fetch customer details');
        }
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching customer detail: $e');
    }
  }
}
