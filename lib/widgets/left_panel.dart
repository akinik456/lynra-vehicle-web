import 'package:flutter/material.dart';

import 'panel_header.dart';
import 'vehicle_search_bar.dart';
import 'vehicle_list.dart';
import 'panel_footer.dart';

class LeftPanel extends StatelessWidget {
  const LeftPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      color: const Color(0xFF1F2937),
      child: const Column(
        children: [
          PanelHeader(),
          SearchBar(),
          VehicleList(),
          PanelFooter(),
        ],
      ),
    );
  }
}