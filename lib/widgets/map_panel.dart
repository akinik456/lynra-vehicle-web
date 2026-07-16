import 'package:flutter/material.dart';

class MapPanel extends StatelessWidget {
  const MapPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF111827),
      child: const Center(
        child: Text(
          'Map Area',
          style: TextStyle(fontSize: 28),
        ),
      ),
    );
  }
}