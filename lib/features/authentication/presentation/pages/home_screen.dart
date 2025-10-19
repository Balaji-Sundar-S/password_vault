import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        backgroundColor: AppConstants.primaryColor,
      ),
      body: const Center(
        child: Text(
          'Welcome to Password Vault for Teams 👋',
          style: AppConstants.bodyStyle,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
