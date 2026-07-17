import 'package:flutter/material.dart';

import '../models/locator_presence.dart';
import 'panel_footer.dart';
import 'panel_header.dart';
import 'vehicle_list.dart';
import 'vehicle_search_bar.dart';

class LeftPanel extends StatelessWidget {
  final List<LocatorPresence> vehicles;
	final String? selectedVehicleId;
	final ValueChanged<String> onVehicleSelected;

	const LeftPanel({
		super.key,
		required this.vehicles,
		required this.selectedVehicleId,
		required this.onVehicleSelected,
	});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      color: const Color(0xFF1F2937),
      child: Column(
        children: [
          const PanelHeader(),
          const VehicleSearchBar(),
          VehicleList(
						vehicles: vehicles,
						selectedVehicleId: selectedVehicleId,
						onVehicleSelected: onVehicleSelected,
					),
          const PanelFooter(),
        ],
      ),
    );
  }
}