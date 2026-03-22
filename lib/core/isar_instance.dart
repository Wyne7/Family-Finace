import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../data/models/app_settings_isar.dart';
import '../data/models/family_member_isar.dart';

/// Opens a single process-wide Isar instance for local persistence.
///
/// Cloud backends (Firebase, Supabase, etc.) can be introduced later by
/// implementing [FamilyRepository] without changing UI/providers.
Future<Isar> openIsar() async {
  final dir = await getApplicationDocumentsDirectory();
  return Isar.open(
    [FamilyMemberIsarSchema, AppSettingsIsarSchema],
    directory: dir.path,
    inspector: false,
  );
}
