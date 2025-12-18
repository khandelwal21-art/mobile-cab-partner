import 'package:flutter/material.dart';
final Map<String, List<Map<String, dynamic>>> menuItems={
  'taxi_owner':[
    {'title': 'Home Screen', 'icon': Icons.home, 'route': '/main-screen'},
    {'title': 'KYC', 'icon': Icons.verified, 'route': '/kyc'},
    {'title': 'My Subscriptions', 'icon':Icons.calendar_today , 'route': '/subscription'},
    {'title': 'My Transactions', 'icon':Icons.currency_rupee_outlined , 'route': '/transactions'},
    {'title': 'Logout', 'icon':Icons.logout, 'route': '/logout'},

  ],

};