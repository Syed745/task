// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';

class CustomAppExceptionWidget extends StatelessWidget {
  const CustomAppExceptionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(
          Icons.cloud_off,
          color: Colors.red,
        ),
        const Text(
            textAlign: TextAlign.center,
            'An error occurred \nPlease try again later \n Check your internet.'),
        const SizedBox(height: 15),
      ],
    );
  }
}
