import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../models/locator_presence.dart';
import '../widgets/vehicle_info_card.dart';

class MapPanel extends StatefulWidget {
  final List<LocatorPresence> locators;
  final String? selectedVehicleId;
	final ValueChanged<String>? onVehicleSelected;

  const MapPanel({
    super.key,
    required this.locators,
    required this.selectedVehicleId,
		this.onVehicleSelected,
  });

  @override
  State<MapPanel> createState() => _MapPanelState();
}

class _MapPanelState extends State<MapPanel> {
  GoogleMapController? _mapController;

  @override
  void didUpdateWidget(covariant MapPanel oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.selectedVehicleId != oldWidget.selectedVehicleId) {
      _moveToSelectedVehicle();
    }
  }

  Future<void> _moveToSelectedVehicle() async {
    if (_mapController == null) return;
    if (widget.selectedVehicleId == null) return;

    final index = widget.locators.indexWhere(
      (e) => e.locatorId == widget.selectedVehicleId,
    );

    if (index == -1) return;

    final vehicle = widget.locators[index];

    await _mapController!.animateCamera(
      CameraUpdate.newLatLngZoom(
        LatLng(
          vehicle.lat,
          vehicle.lng,
        ),
        16,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
		final selectedVehicle = widget.selectedVehicleId == null
			? null
			: widget.locators.cast<LocatorPresence?>().firstWhere(
					(e) => e?.locatorId == widget.selectedVehicleId,
					orElse: () => null,
				);
				
    final markers = widget.locators.map((locator) {
			final selected =
					locator.locatorId == widget.selectedVehicleId;

			return Marker(
				markerId: MarkerId(locator.locatorId),
				position: LatLng(
					locator.lat,
					locator.lng,
				),
				onTap: () {
					 widget.onVehicleSelected?.call(locator.locatorId);
				},
				infoWindow: InfoWindow(
					title: locator.locatorPlate.isEmpty
							? locator.locatorId
							: locator.locatorPlate,
					snippet:
							'${locator.status} • Battery ${locator.battery}%',
				),
			);
		}).toSet();
    final initialTarget = widget.locators.isNotEmpty
        ? LatLng(
            widget.locators.first.lat,
            widget.locators.first.lng,
          )
        : const LatLng(
            40.0164648,
            32.8662597,
          );

    return Stack(
		
			children: [
				GoogleMap(
					onMapCreated: (controller) {
						_mapController = controller;
					},
					initialCameraPosition: CameraPosition(
						target: initialTarget,
						zoom: 16,
					),
					markers: markers,
					myLocationButtonEnabled: false,
					zoomControlsEnabled: true,
					mapToolbarEnabled: false,
					compassEnabled: true,
				),
				if (selectedVehicle != null)
				Positioned(
					top: 16,
					right: 16,
					child: VehicleInfoCard(
						vehicle: selectedVehicle!,
					),
				),
			],
			
		);
  }
}