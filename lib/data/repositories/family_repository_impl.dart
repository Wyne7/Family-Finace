import 'dart:convert';

import 'package:isar/isar.dart';

import '../../core/constants.dart';
import '../../domain/models/family_member.dart';
import '../mappers/family_member_mapper.dart';
import '../models/app_settings_isar.dart';
import '../models/family_member_isar.dart';
import 'family_repository.dart';

/// Isar-backed repository — swap for a remote implementation in v2+.
class FamilyRepositoryImpl implements FamilyRepository {
  FamilyRepositoryImpl(this._isar);

  final Isar _isar;

  @override
  Future<void> dispose() => _isar.close();

  @override
  Stream<List<FamilyMember>> watchMembers() {
    return _isar.familyMemberIsars
        .where()
        .anyId()
        .watch(fireImmediately: true)
        .map((rows) => rows.map(familyMemberFromIsar).toList());
  }

  @override
  Future<List<FamilyMember>> getMembers() async {
    final rows = await _isar.familyMemberIsars.where().anyId().findAll();
    return rows.map(familyMemberFromIsar).toList();
  }

  @override
  Future<bool> isOnboardingComplete() async {
    final s = await _isar.appSettingsIsars.get(1);
    return s?.onboardingComplete ?? false;
  }

  @override
  Future<void> setOnboardingComplete(bool value) async {
    await _isar.writeTxn(() async {
      await _isar.appSettingsIsars.put(
        AppSettingsIsar()
          ..id = 1
          ..onboardingComplete = value,
      );
    });
  }

  @override
  Future<void> addMember(FamilyMember member) async {
    _validateMember(member);
    await _isar.writeTxn(() async {
      await _isar.familyMemberIsars.put(familyMemberToIsar(member));
    });
  }

  @override
  Future<void> updateMember(FamilyMember member) async {
    if (member.id == 0) {
      throw StateError('အသစ်ထည့်သော အဖွဲ့ဝင်ကို ပြင်ဆင်မရပါ');
    }
    _validateMember(member);
    await _isar.writeTxn(() async {
      await _isar.familyMemberIsars.put(familyMemberToIsar(member));
    });
  }

  @override
  Future<void> deleteMember(int id) async {
    await _isar.writeTxn(() async {
      await _isar.familyMemberIsars.delete(id);
    });
  }

  @override
  Future<String> exportJson() async {
    final members = await getMembers();
    final map = <String, dynamic>{
      'version': kBackupFormatVersion,
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'members': members
          .map(
            (m) => <String, dynamic>{
              'name': m.name,
              'dailyIncome': m.dailyIncome,
              'dailyExpense': m.dailyExpense,
            },
          )
          .toList(),
    };
    const encoder = JsonEncoder.withIndent('  ');
    return encoder.convert(map);
  }

  @override
  Future<void> importJson(String json) async {
    final dynamic decoded = jsonDecode(json);
    if (decoded is! Map<String, dynamic>) {
      throw FormatException('ဘက်အပ် ဖော်မတ် မမှန်ကန်ပါ');
    }
    final version = decoded['version'];
    if (version is! int || version > kBackupFormatVersion) {
      throw FormatException('ဘက်အပ် ဗားရှင်း မကိုက်ညီပါ');
    }
    final raw = decoded['members'];
    if (raw is! List<dynamic>) {
      throw FormatException('အဖွဲ့ဝင် စာရင်း မရှိပါ');
    }
    final members = <FamilyMember>[];
    for (final item in raw) {
      if (item is! Map<String, dynamic>) continue;
      final name = item['name'];
      final di = item['dailyIncome'];
      final de = item['dailyExpense'];
      if (name is! String) continue;
      if (di is! num || de is! num) continue;
      members.add(
        FamilyMember(
          id: 0,
          name: name.trim(),
          dailyIncome: di.toDouble(),
          dailyExpense: de.toDouble(),
        ),
      );
    }
    for (final m in members) {
      _validateMember(m);
    }
    await _isar.writeTxn(() async {
      await _isar.familyMemberIsars.clear();
      for (final m in members) {
        await _isar.familyMemberIsars.put(familyMemberToIsar(m));
      }
      await _isar.appSettingsIsars.put(
        AppSettingsIsar()
          ..id = 1
          ..onboardingComplete = true,
      );
    });
  }

  void _validateMember(FamilyMember member) {
    if (member.name.trim().isEmpty) {
      throw ArgumentError('အမည် ထည့်သွင်းရန် လိုအပ်ပါသည်');
    }
    if (member.dailyIncome < 0 || member.dailyExpense < 0) {
      throw ArgumentError('ငွေပမာဏ နှုတ်မရပါ');
    }
  }
}
