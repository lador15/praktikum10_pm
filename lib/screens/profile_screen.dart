import 'package:flutter/material.dart';
import '../widgets/tab3_content.dart';
import '../utils/constants.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Tab3Content(
        onNavigate: () {
          Navigator.pop(context);
        },
        color: AppConstants.tabColors[2], // Teal color
        lightColor: AppConstants.tabLightColors[2],
      ),
    );
  }
}
