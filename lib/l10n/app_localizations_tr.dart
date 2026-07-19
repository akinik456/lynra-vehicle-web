// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'LynraFleet';

  @override
  String get login => 'Giriş';

  @override
  String get email => 'E-posta';

  @override
  String get password => 'Şifre';

  @override
  String get signIn => 'Giriş Yap';

  @override
  String get logout => 'Çıkış Yap';

  @override
  String get dashboard => 'Kontrol Paneli';

  @override
  String get webAccessInactive => 'Web erişimi aktif değil.';

  @override
  String get activateFromMobile =>
      'Lütfen web erişimini LynraFleet mobil uygulamasından etkinleştirin.';

  @override
  String get vehicleFleet => 'Araç Filosu';
}
