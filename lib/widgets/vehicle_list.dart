import 'package:flutter/material.dart';

class VehicleList extends StatelessWidget {
  const VehicleList({super.key});

  @override
  Widget build(BuildContext context) {
    return const Expanded(
      child: Center(
        child: Text(
          'No vehicles',
          style: TextStyle(
            fontSize: 18,
            color: Colors.white54,
          ),
        ),
      ),
    );
  }
}