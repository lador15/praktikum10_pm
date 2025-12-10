import 'package:flutter/material.dart';

class AppConstants {
  static const List<Color> tabColors = [
    Color(0xFF6A11CB), // Purple
    Color(0xFF2575FC), // Blue
    Color(0xFF00B09B), // Teal
  ];

  static const List<Color> tabLightColors = [
    Color(0xFFF3E5F5), // Light Purple
    Color(0xFFE3F2FD), // Light Blue
    Color(0xFFE0F2F1), // Light Teal
  ];

  static const List<String> tabTitles = ['Dashboard', 'Analytics', 'Settings'];

  static const List<String> tabSubtitles = [
    'Monitor your activities',
    'View detailed insights',
    'Configure preferences'
  ];

  static const List<IconData> tabIcons = [
    Icons.dashboard_rounded,
    Icons.analytics_rounded,
    Icons.settings_rounded,
  ];

  // Bottom Navigation Items
  static const List<Map<String, dynamic>> bottomNavItems = [
    {'icon': Icons.home, 'label': 'Home'},
    {'icon': Icons.search, 'label': 'Search'},
    {'icon': Icons.notifications, 'label': 'Notifications'},
    {'icon': Icons.person, 'label': 'Profile'},
  ];

  // AppBar Titles for main navigation
  static const List<String> appBarTitles = [
    'Modern Dashboard',
    'Search',
    'Notifications',
    'Profile Settings',
  ];

  // Tambahkan style untuk konsistensi
  static TextStyle titleStyle(Color color) {
    return TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: color,
    );
  }

  static TextStyle subtitleStyle() {
    return const TextStyle(
      fontSize: 14,
      color: Colors.grey,
      fontWeight: FontWeight.w500,
    );
  }
}
