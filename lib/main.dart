import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';

void main() {
  runApp(const VehicleWebApp());
}

class VehicleWebApp extends StatelessWidget {
  const VehicleWebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vehicle Web',
      theme: ThemeData.dark(),
      home: const DashboardPage(),
    );
  }
}