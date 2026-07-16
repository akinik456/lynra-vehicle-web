import 'package:flutter/material.dart';

class VehicleSearchBar extends StatelessWidget {
  const VehicleSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search vehicle...',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}