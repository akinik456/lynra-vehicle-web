import 'package:flutter/material.dart';
import '../models/locator_presence.dart';
import '../utils/time_helper.dart';


class VehicleInfoCard extends StatelessWidget {
  final LocatorPresence vehicle;

  const VehicleInfoCard({
    super.key,
    required this.vehicle,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF273449),
      elevation: 6,
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        width: 240,
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						mainAxisSize: MainAxisSize.min,
						children: [
							Text(
								vehicle.locatorPlate,
								style: const TextStyle(
									fontSize: 18,
									fontWeight: FontWeight.bold,
								),
							),
							const SizedBox(height: 4),
							Text(
								vehicle.locatorName,
								style: const TextStyle(
									fontSize: 14,
									color: Colors.white70,
								),
							),
							const SizedBox(height: 12),

							Row(
								children: [
									Container(
										width: 12,
										height: 12,
										decoration: BoxDecoration(
											shape: BoxShape.circle,
											color: vehicle.status == 'online'
													? Colors.greenAccent
													: Colors.redAccent,
										),
									),
									const SizedBox(width: 8),
									Text(
										vehicle.status == 'online'
												? 'Online'
												: TimeHelper.formatOfflineSince(vehicle.offlineSince),
										style: const TextStyle(
											fontSize: 13,
											color: Colors.white70,
										),
									),
									const Spacer(),
									Text(
										'🔋${vehicle.battery}%',
										style: const TextStyle(
											fontSize: 13,
											fontWeight: FontWeight.w600,
										),
									),
								],
							),
							const SizedBox(height: 10),
							Row(
								mainAxisSize: MainAxisSize.min,
								children: [
									Icon(
										Icons.local_parking_rounded,
										size: 16,
										color: Colors.white70,
									),
									const SizedBox(width: 6),
									Text(
										vehicle.speedKmh > 0
												? '${vehicle.speedKmh.toStringAsFixed(0)} km/h'
												: 'Parked',
										style: const TextStyle(
											fontSize: 14,
											color: Colors.white70,
											fontWeight: FontWeight.w600,
										),
									),
								],
							),
							const SizedBox(height: 12),
							const Text(
								'Address',
								style: TextStyle(
									fontSize: 13,
									color: Colors.white60,
									fontWeight: FontWeight.w700,
								),
							),

							const SizedBox(height: 4),

							Text(
								vehicle.address,
								style: const TextStyle(
									fontSize: 13,
									color: Colors.white60,
								),
							),
							const SizedBox(height: 12),

							const Text(
								'Updated',
								style: TextStyle(
									fontSize: 13,
									color: Colors.white60,
									fontWeight: FontWeight.w700,
								),
							),

							const SizedBox(height: 4),

							Text(
								TimeHelper.formatDateTime(vehicle.lastSeen),
								style: const TextStyle(
									fontSize: 13,
									color: Colors.white70,
								),
							),							
						],
					),
        ),
      ),
    );
  }
}