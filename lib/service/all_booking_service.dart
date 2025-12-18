import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../model/booking.dart';
import '../model/vehicle.dart';

class AllBookingService extends GetxService {

  final String baseUrl = 'https://mobilecabpartner.com/api';

  Future<List<Booking>> fetchAllBookings() async {
    final url = Uri.parse('$baseUrl/allBookings');
    final response = await http.get(url);

    print('Status code: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List<dynamic> bookingsJson = data['data'] ?? [];
      return bookingsJson.map((json) => Booking.fromJson(json)).toList();
    } else {
      throw Exception('Failed to fetch bookings');
    }
  }

  Future<void> createBooking(Map<String, dynamic> bookingData) async {
    final url = Uri.parse('$baseUrl/createBookingOrder');
    try {
      print('Sending booking JSON: ${jsonEncode(bookingData)}');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(bookingData),
      );

      print('Status code: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Success
        return;
      } else {
        // Extract error message if API gives details
        String errorMessage;
        try {
          final errorData = jsonDecode(response.body);
          errorMessage = errorData['message'] ?? 'Failed to create booking';
        } catch (_) {
          errorMessage = 'Failed to create booking';
        }
        throw Exception(errorMessage);
      }
    } catch (e) {
      print('createBooking exception: $e');
      rethrow;
    }
  }

  Future<List<Vehicle>> fetchCabsAvailable() async {
    final url = Uri.parse('$baseUrl/all_vehicle');
    try {
      final response = await http.get(
        url,
      );

      print('Status code: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> bookingsJson = data['data'] ?? [];
        return bookingsJson.map((json) => Vehicle.fromJson(json)).toList();
        // Success
      } else {
        String errorMessage;
        try {
          final errorData = jsonDecode(response.body);
          errorMessage = errorData['message'] ?? 'Failed to create booking';
        } catch (_) {
          errorMessage = 'Failed to create booking';
        }
        throw Exception(errorMessage);
      }
    } catch (e) {
      print('createBooking exception: $e');
      rethrow;
    }
  }

  Future<Booking> fetchBooking(String bookingId) async {
    final url = Uri.parse('$baseUrl/allBookings/$bookingId');
    final response = await http.get(url);

    print('Status code: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Booking.fromJson(data['data']);
    } else {
      throw Exception('Failed to fetch booking');
    }
  }

}
