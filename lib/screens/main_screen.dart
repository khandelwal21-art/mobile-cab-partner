import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:mobilecabpartnerr/Profile.dart';
import 'package:mobilecabpartnerr/screens/bookings_screen.dart';
import 'package:mobilecabpartnerr/taxi_driver/bookings.dart';

import '../controller/all_booking_controller.dart';
import '../controller/wallet_controller.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with AutomaticKeepAliveClientMixin {
  final AllBookingsController bookingController = Get.find<AllBookingsController>();
  final WalletController walletController = Get.find<WalletController>();

  final NotchBottomBarController notchController = NotchBottomBarController(index: 0);

  int currentIndex = 0;
  Timer? _walletTimer;

  final List<Widget> pages = [
    TaxiDriverBookingsScreen(),
    const ProfileScreen(),
    BookingsScreen(),
  ];

  @override
  bool get wantKeepAlive => true; // Keep state alive when switching tabs

  @override
  void initState() {
    super.initState();
    // Start polling only if starting on Home tab
    if (currentIndex == 0) {
      _startWalletPolling();
    }
  }

  void _startWalletPolling() {
    _walletTimer?.cancel(); // Cancel any existing
    _walletTimer = Timer.periodic(const Duration(seconds: 5), (_) async {
      if (mounted && currentIndex == 0) {
        // Only refresh when on Home tab
        await walletController.loadWallet();
        // Optional: await Get.find<TransactionController>().loadTransactions();
      }
    });
  }

  void _stopWalletPolling() {
    _walletTimer?.cancel();
    _walletTimer = null;
  }

  @override
  void dispose() {
    _stopWalletPolling();
    super.dispose();
  }

  void _onTabChanged(int index) {
    setState(() {
      currentIndex = index;
    });

    if (index == 0) {
      _startWalletPolling();
      // Optional: immediate refresh when returning to Home
      walletController.loadWallet();
    } else {
      _stopWalletPolling();
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin

    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: AnimatedNotchBottomBar(
        color: Colors.white,
        notchColor: const Color(0xFFFF7F50),
        bottomBarItems: const [
          BottomBarItem(
            inActiveItem: Icon(Icons.home_filled, color: Colors.grey),
            activeItem: Icon(Icons.home_filled, color: Colors.white),
            itemLabel: 'Home',
          ),
          BottomBarItem(
            inActiveItem: Icon(Icons.person_outline, color: Colors.grey),
            activeItem: Icon(Icons.person_outline, color: Colors.white),
            itemLabel: 'Profile',
          ),
          BottomBarItem(
            inActiveItem: Icon(Icons.list_alt_outlined, color: Colors.grey),
            activeItem: Icon(Icons.list_alt_outlined, color: Colors.white),
            itemLabel: 'Bookings',
          ),
        ],
        onTap: _onTabChanged,
        bottomBarWidth: MediaQuery.of(context).size.width,
        notchBottomBarController: notchController,
        kIconSize: 28,
        kBottomRadius: 24,
      ),
    );
  }
}