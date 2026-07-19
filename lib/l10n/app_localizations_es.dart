// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'LynraFleet';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get signIn => 'Entrar';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get dashboard => 'Panel';

  @override
  String get webAccessInactive => 'El acceso web no está activo.';

  @override
  String get activateFromMobile =>
      'Activa el acceso web desde la aplicación móvil LynraFleet.';

  @override
  String get vehicleFleet => 'Flota de Vehículos';
}
