import 'package:isar/isar.dart';

part 'app_settings_isar.g.dart';

/// Singleton-style settings row (fixed id = 1).
@collection
class AppSettingsIsar {
  Id id = 1;

  bool onboardingComplete = false;
}
