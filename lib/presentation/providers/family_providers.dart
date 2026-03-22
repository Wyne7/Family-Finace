import 'package:hooks_riverpod/hooks_riverpod.dart';

// Manual providers keep the same analyzer stack as [isar_generator]; @riverpod
// codegen can be reintroduced later with dependency upgrades or overrides.

import '../../data/repositories/family_repository.dart';
import '../../domain/models/family_member.dart';
import '../../domain/models/family_totals.dart';

/// Injected in [main] after Isar opens — swap implementation for cloud sync.
final familyRepositoryProvider = Provider<FamilyRepository>((ref) {
  throw StateError('familyRepositoryProvider must be overridden in main.dart');
});

/// Live list of members; use [AsyncValue] for loading / errors in UI.
final familyMembersStreamProvider =
    StreamProvider<List<FamilyMember>>((ref) {
  return ref.watch(familyRepositoryProvider).watchMembers();
});

/// Whether first-run onboarding has completed.
final onboardingCompleteProvider = FutureProvider<bool>((ref) {
  return ref.watch(familyRepositoryProvider).isOnboardingComplete();
});

/// Derived totals for dashboard, charts, and reports.
final familyTotalsProvider = Provider<FamilyTotals>((ref) {
  final async = ref.watch(familyMembersStreamProvider);
  return async.when(
    data: FamilyTotals.fromMembers,
    loading: FamilyTotals.empty,
    error: (e, _) => FamilyTotals.empty(),
  );
});
