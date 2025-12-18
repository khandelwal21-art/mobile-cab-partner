import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_pages.dart';
import '../widgets/buildRoleCard.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              const Text(
                'Welcome to\nJaipur Taxi Network',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D47A1),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Choose your role to continue',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 60),
              BuildRoleCard(
                icon: Icons.person_outline,
                title: 'Taxi Driver',
                subtitle: 'Post bookings with customer details and commission rates',
                onTap: () => Get.toNamed(Routes.login),
              ),
              const SizedBox(height: 20),
              BuildRoleCard(
                icon: Icons.local_taxi_outlined,
                title: 'Vehicle Owner',
                subtitle: 'Browse and accept bookings to grow your business',
                onTap: () => Get.toNamed(Routes.login),
              ),
            ],
          ),
        ),
      ),
    );
  }


}
