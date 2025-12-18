import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';

class KycService extends GetxService {
  final String baseUrl = 'https://mobilecabpartner.com/api';

  Future<void> submitKyc({
    required int userId,
    required String name,
    required String city,
    required String address,
    required String pinCode,
    required String mobile,
    required String panNo,
    required String aadhaarNo,
    File? panFrontImage,
    File? panBackImage,
    File? aadhaarFront,
    File? aadhaarBack,
    File? profileImage,
  }) async {
    final uri = Uri.parse('$baseUrl/addkyc');
    var request = http.MultipartRequest('POST', uri);

    // Add text fields
    request.fields['user_id'] = userId.toString();
    request.fields['name'] = name;
    request.fields['city'] = city;
    request.fields['address'] = address;
    request.fields['pincode'] = pinCode;
    request.fields['mobile'] = mobile;
    request.fields['pan_no'] = panNo;
    request.fields['adhar_no'] = aadhaarNo;

    // Helper for adding files
    Future<void> addFileToRequest(String fieldName, File? file) async {
      if (file == null) return;

      final mimeType = lookupMimeType(file.path) ?? 'application/octet-stream';
      final mimeTypeData = mimeType.split('/');
      final fileStream = http.ByteStream(file.openRead());
      final length = await file.length();

      final multipartFile = http.MultipartFile(
        fieldName,
        fileStream,
        length,
        filename: file.path.split('/').last,
        contentType: MediaType(mimeTypeData[0], mimeTypeData[1]),
      );
      request.files.add(multipartFile);
    }

    await addFileToRequest('pan_image', panFrontImage);
    await addFileToRequest('pan_back_image', panBackImage);
    await addFileToRequest('adhar_front', aadhaarFront);
    await addFileToRequest('adhar_back', aadhaarBack);
    await addFileToRequest('profile_image', profileImage);

    // Send request and handle response
    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    print(response.statusCode);
    print(response.body);
    final Map<String, dynamic> jsonRes = jsonDecode(response.body);


    if (jsonRes['status']==true) {
      return ;
    }else{
      throw Exception(jsonRes['message'] ?? 'An unknown error occurred, please try again');

    }

}

  Future<Map<String, dynamic>?> fetchAllKycDetails() async {
    final url = Uri.parse('$baseUrl/all_kyc');
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({}),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return data;
      } else {
        print('Failed to fetch KYC: ${response.statusCode} ${response.body}');
        return null;
      }
    } catch (e) {
      print('Exception in fetchAllKycDetails: $e');
      return null;
    }
  }

}
