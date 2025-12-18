import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:mobilecabpartnerr/model/subscription_plan_model.dart';

class SubscriptionModelService extends GetxService{

  Future<Map<String, dynamic>?> addSubscriptionPackage(Map<String,dynamic> data)async{
    final String baseUrl = 'https://mobilecabpartner.com/api';
    
    try{
      final url = Uri.parse('$baseUrl/add_update_subscription');

      final response=await http.post(url,
          headers: {
        "content-type":'application/json'

      },
        body: jsonEncode(data)
      );
      print(response.body);
      print(response.statusCode);

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Decode JSON string response.body to Map
        print(response.body);
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        print('Failed with status code: ${response.body}');
        return null;
      }
    }catch(e){
      return null;
      
    }


  }

  final String baseUrl = 'https://mobilecabpartner.com/api';

  Future<List<SubscriptionPlanModel>> getAllSubscriptions()async{
    final url=Uri.parse('$baseUrl/all_subscription');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> bookingsJson = data['data'] ?? [];
        return bookingsJson
            .map((json) => SubscriptionPlanModel.fromJson(json))
            .toList();
      } else {
        print('Failed to fetch subscriptions: ${response.statusCode}');
        return [];
      }
    }
      catch(e){
        print('Exception fetching subscriptions: $e');
        return [];
    }



    
  }

  Future<Map<String, dynamic>?> fetchAllSubscriptions() async {
    final uri = Uri.parse("$baseUrl/purchase_subscription");

    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print("Subscription Error: ${response.body}");
        return null;
      }
    } catch (e) {
      print("Exception: $e");
      return null;
    }
  }
}