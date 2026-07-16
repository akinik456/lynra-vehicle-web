import 'package:flutter/material.dart';
import '../widgets/left_panel.dart';
import '../widgets/map_panel.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Row(
        children: [
          LeftPanel(),
          Expanded(
            child: MapPanel(),
          ),
        ],
      ),
    );
  }
}