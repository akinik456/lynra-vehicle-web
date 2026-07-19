import 'dart:async';

import 'package:flutter/material.dart';

import '../constants/app_config.dart';
import '../models/locator_presence.dart';
import '../services/presence_service.dart';
import '../services/vehicle_info_service.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/left_panel.dart';
import '../widgets/map_panel.dart';
import '../services/fleet_manager_service.dart';
import '../extensions/context_extensions.dart';// Text(context.l10n.login)

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  StreamSubscription<List<LocatorPresence>>? _presenceSubscription;

  List<LocatorPresence> _locators = [];
  Map<String, Map<String, String>> _vehicleInfo = {};

  String? _selectedVehicleId;
	bool _hasWebAccess = true;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
		final groupId = await FleetManagerService.getCurrentGroupId();

		if (groupId == null) {
			if (!mounted) return;

			setState(() {
				_hasWebAccess = false;
			});

			return;
		}

		await _loadVehicleInfo(groupId);

		_presenceSubscription = PresenceService.watchLocators(
			groupId: groupId,
		).listen((locators) {
			for (final locator in locators) {
				final info = _vehicleInfo[locator.locatorId];

				debugPrint(
					'VEHICLE MERGE => '
					'locatorId=${locator.locatorId} '
					'info=$info',
				);

				if (info != null) {
					locator.locatorName = info['locatorName'] ?? '';
					locator.locatorPlate = info['locatorPlate'] ?? '';
				}
			}

			if (!mounted) return;

			setState(() {
				_locators = locators;
			});
		});
	}

  Future<void> _loadVehicleInfo(String groupId) async {
		try {
			_vehicleInfo = await VehicleInfoService.loadAllVehicleInfo(
				groupId: groupId,
			);

			debugPrint(
				'VEHICLE INFO => '
				'count=${_vehicleInfo.length} '
				'data=$_vehicleInfo',
			);
		} catch (e) {
			debugPrint(
				'VEHICLE INFO ERROR => $e',
			);
		}
	}
	
  void _selectVehicle(String vehicleId) {
    setState(() {
      _selectedVehicleId = vehicleId;
    });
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
          const DashboardHeader(),
          Expanded(
            child: _hasWebAccess
              ? Row(
              children: [
                SizedBox(
                  width: 360,
                  child: LeftPanel(
                    vehicles: _locators,
                    selectedVehicleId: _selectedVehicleId,
                    onVehicleSelected: _selectVehicle,
                  ),
                ),

                Expanded(
                  child: MapPanel(
                    locators: _locators,
                    selectedVehicleId: _selectedVehicleId,
                    onVehicleSelected: _selectVehicle,
                  ),
                ),
              ],
            )
						: const Center(
                  child: Text(
                    'Web access is not active.\n\n'
                    'Please activate web access from the LynraFleet mobile application.',
                    textAlign: TextAlign.center,
                  ),
                ),			
          ),
        ],
      ),
    );
  }
}