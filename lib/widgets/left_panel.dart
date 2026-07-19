import 'package:flutter/material.dart';

import '../models/locator_presence.dart';
import 'panel_footer.dart';
import 'panel_header.dart';
import 'vehicle_list.dart';
import 'vehicle_search_bar.dart';

class LeftPanel extends StatefulWidget {	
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
  State<LeftPanel> createState() =>
      _LeftPanelState();
}

 class _LeftPanelState extends State<LeftPanel> {
	String _search = '';

  @override
  Widget build(BuildContext context) {
    final filteredVehicles = widget.vehicles.where((vehicle) {
      final query = _search.trim().toLowerCase();

      if (query.isEmpty) return true;

      return vehicle.locatorPlate.toLowerCase().contains(query) ||
          vehicle.locatorName.toLowerCase().contains(query) ||
          vehicle.address.toLowerCase().contains(query);
    }).toList();

    return Column(
      children: [
        VehicleSearchBar(
          onChanged: (value) {
            setState(() {
              _search = value;
            });
          },
        ),
        VehicleList(
					vehicles: filteredVehicles,
					selectedVehicleId: widget.selectedVehicleId,
					onVehicleSelected: widget.onVehicleSelected,
				),
      ],
    );
  }
}