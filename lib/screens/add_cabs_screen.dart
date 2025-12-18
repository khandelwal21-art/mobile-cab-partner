import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../service/auth_service.dart';

class Destination {
  final TextEditingController controller = TextEditingController();
}

class AddCabRouteScreen extends StatefulWidget {
  const AddCabRouteScreen({super.key});

  @override
  State<AddCabRouteScreen> createState() => _AddCabRouteScreenState();
}

class _AddCabRouteScreenState extends State<AddCabRouteScreen> {
  final AuthService auth = Get.find<AuthService>();

  final List<Destination> destinations = [];
  final TextEditingController totalPriceController = TextEditingController();

  bool isLoading = false;

  String? selectedCabName;
  String? selectedCabType;

  final List<String> cabNames = ['SUV', 'Sedan', 'Maruti', 'Hatchback'];
  final List<String> cabTypes = ['One Way', 'Two Way', 'Round'];

  @override
  void initState() {
    super.initState();
    destinations.add(Destination());
    destinations.add(Destination());
  }

  void addDestination() {
    setState(() {
      destinations.add(Destination());
    });
  }

  void removeDestination(int index) {
    if (destinations.length <= 2) {
      Get.snackbar('Error', 'Minimum 2 destinations required');
      return;
    }
    destinations[index].controller.dispose();
    setState(() {
      destinations.removeAt(index);
    });
  }

  Future<void> saveRoute() async {
    if (selectedCabName == null) {
      Get.snackbar('Error', 'Select Cab Name');
      return;
    }

    if (selectedCabType == null) {
      Get.snackbar('Error', 'Select Cab Type');
      return;
    }

    if (totalPriceController.text.trim().isEmpty ||
        double.tryParse(totalPriceController.text.trim()) == null) {
      Get.snackbar('Error', 'Enter valid total trip price');
      return;
    }

    for (int i = 0; i < destinations.length; i++) {
      if (destinations[i].controller.text.trim().isEmpty) {
        Get.snackbar('Error', 'Enter Destination ${i + 1}');
        return;
      }
    }

    setState(() => isLoading = true);

    try {
      // ================= CREATE ROUTE =================
      final routePayload = {
        "user_id": auth.userId,
        "cab_name": selectedCabName,
        "cab_type": selectedCabType,
      };

      final routeRes = await http.post(
        Uri.parse('https://mobilecabpartner.com/api/add_cab_route'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(routePayload),
      );

      final routeData = jsonDecode(routeRes.body);

      if (routeData['status'] != true) {
        throw routeData['message'] ??
            routeData['error'] ??
            'Route API failed';
      }

      final int routeId = int.parse(routeData['route_id'].toString());

      // ================= SEND DESTINATIONS ARRAY =================
      final destinationNames =
      destinations.map((d) => d.controller.text.trim()).toList();

      final destPayload = {
        "user_id": auth.userId,
        "route_id": routeId,
        "destination_name": destinationNames,
        "destination_order": 1,
        "price_from_previous": double.parse(totalPriceController.text.trim()), // Fixed space typo
      };

      final destRes = await http.post(
        Uri.parse('https://mobilecabpartner.com/api/add_cab_route_destination'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(destPayload),
      );

      final destData = jsonDecode(destRes.body);

      if (destData['status'] != true) {
        throw destData['message'] ?? destData['error'] ?? 'Destination API failed';
      }

      // Success: Go back first, then show snackbar
      Get.back();

      Get.snackbar(
        'Success',
        'Cab route added successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 4),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
    } catch (e) {
      print("❌ ERROR => $e");
      Get.snackbar(
        'API Error',
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 6),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    for (var d in destinations) {
      d.controller.dispose();
    }
    totalPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        leading: const BackButton(color: Colors.black),
        title: const Text(
          'Add Cabs',
          style: TextStyle(
            color: Colors.deepOrange,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Cab Name Dropdown
            DropdownButtonFormField<String>(
              value: selectedCabName,
              decoration: InputDecoration(
                labelText: 'Cab Name',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              items: cabNames.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => selectedCabName = v),
            ),
            const SizedBox(height: 12),

            // Cab Type Dropdown
            DropdownButtonFormField<String>(
              value: selectedCabType,
              decoration: InputDecoration(
                labelText: 'Cab Type',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              items: cabTypes.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => selectedCabType = v),
            ),
            const SizedBox(height: 20),

            // Dynamic Destinations
            Expanded(
              child: ListView.builder(
                itemCount: destinations.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Destination ${index + 1}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: destinations[index].controller,
                          decoration: InputDecoration(
                            hintText: 'Enter destination',
                            hintStyle: const TextStyle(color: Colors.grey),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          ),
                        ),
                        if (destinations.length > 2)
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () => removeDestination(index),
                              child: const Text(
                                'Remove',
                                style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Total Trip Price
            TextField(
              controller: totalPriceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Total Trip Price',
                prefixText: '₹ ',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              ),
            ),
            const SizedBox(height: 20),

            // Add Destination Button (Big Orange)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: addDestination,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                ),
                child: const Text(
                  'Add Destination',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Save Route Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : saveRoute,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                  'Save Route',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}