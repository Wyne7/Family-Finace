// Family Finance — မိသားစု ဘဏ္ဍာရေး
//
// Future-proofing: persistence is isolated behind [FamilyRepository]; swapping
// Isar for Firebase/Supabase (or adding multi-user accounts, cloud sync, PDF
// export, and extra locales) should touch only the data layer and repository
// implementations — UI and Riverpod providers stay stable for Version 2.0+.

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'core/app_strings.dart';
import 'core/isar_instance.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/family_repository_impl.dart';
import 'features/onboarding/onboarding_flow.dart';
import 'features/shell/main_shell.dart';
import 'presentation/providers/family_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final isar = await openIsar();
  final repository = FamilyRepositoryImpl(isar);

  runApp(
    ProviderScope(
      overrides: [
        familyRepositoryProvider.overrideWithValue(repository),
      ],
      child: const FamilyFinanceApp(),
    ),
  );
}

class FamilyFinanceApp extends ConsumerWidget {
  const FamilyFinanceApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onboarding = ref.watch(onboardingCompleteProvider);

    return MaterialApp(
      title: AppStrings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: onboarding.when(
        data: (done) => done ? const MainShell() : const OnboardingFlow(),
        loading: () => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
        error: (e, _) => Scaffold(
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                '${AppStrings.errorOccurred}: $e',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
