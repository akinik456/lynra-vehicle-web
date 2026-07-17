import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart';
import 'pages/dashboard_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
	await FirebaseAuth.instance.signInAnonymously();

	debugPrint(
		'VEHICLE WEB AUTH => '
		'${FirebaseAuth.instance.currentUser?.uid}',
	);

  runApp(const VehicleWebApp());
}

class VehicleWebApp extends StatelessWidget {
  const VehicleWebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vehicle Web',
      theme: ThemeData.dark(),
      home: const DashboardPage(),
    );
  }
}