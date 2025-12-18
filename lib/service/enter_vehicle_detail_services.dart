import 'dart:convert';
import 'dart:io';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:http/http.dart' as http;
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';

class EnterVehicleDetailService extends GetxService {
  final String baseUrl = 'https://mobilecabpartner.com/api';

  Future<void> submitDriverDetails({
    required int userId,
    required String driverName,
    required String driverNumber,
    required String driverPhone,
    required String gadiNumber,
    required String bookingId,
    File? vehiclePhoto,
    File? driverLicense,
    File? registrationCertificate,
  }) async {
    final uri = Uri.parse('$baseUrl/submit_driver_details');
    var request = http.MultipartRequest('POST', uri);

    // Add text fields
    request.fields['user_id'] = userId.toString();
    request.fields['driver_name'] = driverName;
    request.fields['driver_number'] = driverNumber;
    request.fields['driver_phone'] = driverPhone;
    request.fields['gadi_number'] = gadiNumber;
    request.fields['booking_id'] = bookingId;

    Future<void> addFile(String fieldName, File? file) async {
      if (file == null) return;
      final mimeType = lookupMimeType(file.path) ?? 'application/octet-stream';
      final mimeParts = mimeType.split('/');
      final stream = http.ByteStream(file.openRead());
      final length = await file.length();

      final multipartFile = http.MultipartFile(
        fieldName,
        stream,
        length,
        filename: file.path.split('/').last,
        contentType: MediaType(mimeParts[0], mimeParts[1]),
      );
      request.files.add(multipartFile);
    }

    // Add files
    await addFile('vehicle_photo', vehiclePhoto);
    await addFile('driver_license', driverLicense);
    await addFile('registration_certificate_image', registrationCertificate);

    final response = await request.send();
    final responseBody = await http.Response.fromStream(response);
    print(responseBody.body);
    if (response.statusCode != 200) {
      String errorMessage = 'Failed to submit driver details';
    }

    try {
      final data = jsonDecode(responseBody.body);

      // Check API response "status" field
      if (data["status"] != 'success') {
        // If "message" is a string, show it; else fallback generic error
        String apiError = data["message"] is String
            ? data["message"]
            : 'Submission failed with unknown error';
        throw Exception(apiError);
      }
    } catch (e) {
      // If JSON parsing or other error occurs, fallback to generic error
      rethrow;
    }
  }
}
