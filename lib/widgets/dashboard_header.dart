import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: Color(0xFF111827),
        border: Border(
          bottom: BorderSide(
            color: Color(0xFF374151),
            width: 1,
          ),
        ),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.local_shipping_rounded,
            color: Color(0xFF38BDF8),
            size: 28,
          ),
          SizedBox(width: 12),
          Text(
            'Vehicle Fleet',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          CircleAvatar(
            radius: 18,
            child: Icon(Icons.person),
          ),
          SizedBox(width: 12),
          Text(
            'Admin',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}