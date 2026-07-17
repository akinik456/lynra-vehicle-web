import '../models/locator_presence.dart';
import 'package:flutter/material.dart';

import 'vehicle_card.dart';

class VehicleList extends StatelessWidget {
  final List<LocatorPresence> vehicles;
	final String? selectedVehicleId;
	final ValueChanged<String> onVehicleSelected;

	const VehicleList({
		super.key,
		required this.vehicles,
		required this.selectedVehicleId,
		required this.onVehicleSelected,
	});

  @override
  Widget build(BuildContext context) {
    return Expanded(
			child: ListView.builder(
				itemCount: vehicles.length,
				itemBuilder: (context, index) {
					final vehicle = vehicles[index];

					return VehicleCard(
						plate: vehicle.locatorPlate.isEmpty
								? vehicle.locatorId
								: vehicle.locatorPlate,
						driverName: vehicle.locatorName.isEmpty
								? 'Driver'
								: vehicle.locatorName,
						isOnline: vehicle.status == 'online',
						speed: 0,
						lastUpdate: 'Battery ${vehicle.battery}%',

						isSelected: vehicle.locatorId == selectedVehicleId,

						onTap: () {
							onVehicleSelected(vehicle.locatorId);
						},
					);
				},
			),
		);
  }
}