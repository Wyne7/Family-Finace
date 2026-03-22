import '../../domain/models/family_member.dart';

/// Persistence boundary — replace this implementation to add cloud sync (Firebase,
/// Supabase, etc.) without changing UI or Riverpod wiring.
abstract class FamilyRepository {
  /// Release native resources (e.g. close Isar).
  Future<void> dispose();

  Stream<List<FamilyMember>> watchMembers();

  Future<List<FamilyMember>> getMembers();

  Future<bool> isOnboardingComplete();

  Future<void> setOnboardingComplete(bool value);

  Future<void> addMember(FamilyMember member);

  Future<void> updateMember(FamilyMember member);

  Future<void> deleteMember(int id);

  /// JSON backup string (UTF-8 text).
  Future<String> exportJson();

  /// Replace local data with backup contents.
  Future<void> importJson(String json);
}
