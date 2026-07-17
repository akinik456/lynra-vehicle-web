import 'package:cloud_firestore/cloud_firestore.dart';

class VehicleInfoService {
  VehicleInfoService._();

  static Future<Map<String, Map<String, String>>> loadAllVehicleInfo() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('locators')
        .get();

    final result = <String, Map<String, String>>{};

    for (final doc in snapshot.docs) {
      final data = doc.data();

      result[doc.id] = {
        'locatorName':
            (data['locatorName'] ?? data['name'] ?? '').toString(),
        'locatorPlate':
            (data['locatorPlate'] ?? '').toString(),
      };
    }

    return result;
  }
}