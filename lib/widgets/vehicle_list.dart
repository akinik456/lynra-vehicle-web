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
						battery:vehicle.battery,
						address: vehicle.address.isEmpty
								? ''
								: vehicle.address,		
						isOnline: vehicle.status == 'online',
						speed: 0,
						lastUpdate: vehicle.speedKmh > 0
						? '${vehicle.speedKmh.toStringAsFixed(0)} km/h'
						: 'Parked',
						offlineSince: vehicle.offlineSince,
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