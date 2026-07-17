class LocatorPresence {
  final String locatorId;

  final double lat;
  final double lng;

  final int battery;

  final bool gpsEnabled;
  final bool geoInside;

  final String status;

  final double accuracy;

  final int movedMeters;

  final int updateCount;

  final int lastSeen;

  final int? stationarySince;
	
	String locatorName;
	String locatorPlate;

  LocatorPresence({
    required this.locatorId,
    required this.lat,
    required this.lng,
    required this.battery,
    required this.gpsEnabled,
    required this.geoInside,
    required this.status,
    required this.accuracy,
    required this.movedMeters,
    required this.updateCount,
    required this.lastSeen,
    this.stationarySince,
		this.locatorName = '',
		this.locatorPlate = '',
  });

  factory LocatorPresence.fromMap(
    String locatorId,
    Map<dynamic, dynamic> map,
  ) {
    return LocatorPresence(
      locatorId: locatorId,

      lat: (map['lat'] ?? 0).toDouble(),
      lng: (map['lng'] ?? 0).toDouble(),

      battery: map['battery'] ?? 0,

      gpsEnabled: map['gpsEnabled'] ?? false,
      geoInside: map['geoInside'] ?? false,

      status: map['status'] ?? 'offline',

      accuracy: (map['accuracy'] ?? 0).toDouble(),

      movedMeters: map['movedSinceLastUpdateMeters'] ?? 0,

      updateCount: map['updateCount'] ?? 0,

      lastSeen: map['lastSeen'] ?? 0,

      stationarySince: map['stationarySince'],
    );
  }
}