import 'dart:async';

import 'package:flutter/material.dart';

import '../services/presence_service.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/left_panel.dart';
import '../widgets/map_panel.dart';
import '../models/locator_presence.dart';
import '../services/vehicle_info_service.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const String _testGroupId =
      '6f9eaf8a-337c-453f-90c5-5464f3d444ed';

  StreamSubscription<List<LocatorPresence>>? _presenceSubscription;
	List<LocatorPresence> _locators = [];
	Map<String, Map<String, String>> _vehicleInfo = {};
	String? _selectedVehicleId;

  @override
	void initState() {
		super.initState();
		_start();
	}
	
	Future<void> _start() async {
		await _loadVehicleInfo();

		_presenceSubscription = PresenceService.watchLocators(
			groupId: _testGroupId,
		).listen((locators) {
			for (final locator in locators) {
				final info = _vehicleInfo[locator.locatorId];

				debugPrint(
					'VEHICLE MERGE => '
					'locatorId=${locator.locatorId} '
					'info=$info',
				);

				if (info != null) {
					locator.locatorName =
							info['locatorName'] ?? '';

					locator.locatorPlate =
							info['locatorPlate'] ?? '';
				}
			}

			if (!mounted) return;

			setState(() {
				_locators = locators;
			});
		});
	}	
	Future<void> _loadVehicleInfo() async {
		try {
			_vehicleInfo =
					await VehicleInfoService.loadAllVehicleInfo();

			debugPrint(
				'VEHICLE INFO => count=${_vehicleInfo.length} '
				'data=$_vehicleInfo',
			);
		} catch (e) {
			debugPrint(
				'VEHICLE INFO ERROR => $e',
			);
		}
	}

  @override
  void dispose() {
    _presenceSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          DashboardHeader(),
          Expanded(
            child: Row(
              children: [
                LeftPanel(
									vehicles: _locators,
									selectedVehicleId: _selectedVehicleId,
									onVehicleSelected: (vehicleId) {
										setState(() {
											_selectedVehicleId = vehicleId;
										});
									},
								),
                Expanded(
                  child: MapPanel(
										locators: _locators,
										selectedVehicleId: _selectedVehicleId,
										onVehicleSelected: (vehicleId) {
											setState(() {
												_selectedVehicleId = vehicleId;
											});
										},
									),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}