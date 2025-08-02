// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';

class UserProfile extends StatelessWidget {
  const UserProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 12),
              const Text(
                "Mitt konto",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 24),

              // Profile Card
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    // Profile Avatar
                    const CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 30, color: Colors.grey),
                    ),
                    const SizedBox(width: 12),

                    // Name & Email
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "My Name",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.white),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "myname@gmail.com",
                          style: TextStyle(fontSize: 13, color: Colors.white70),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "07XXXXXXXX",
                          style: TextStyle(fontSize: 13, color: Colors.white70),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Menu Options
              _buildMenuItem(Icons.settings_outlined, "Kontoinställningar"),
              const SizedBox(height: 16),
              _buildMenuItem(Icons.credit_card_outlined, "Mina betalmetoder"),
              const SizedBox(height: 16),
              _buildMenuItem(Icons.sports_soccer_outlined, "Support"),
            ],
          ),
        ),
      ),
    );
  }

  /// Reusable widget for menu items
  Widget _buildMenuItem(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: Colors.black, size: 26),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
              fontSize: 16, color: Colors.black, fontWeight: FontWeight.normal),
        ),
      ],
    );
  }
}
