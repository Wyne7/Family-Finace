import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/app_strings.dart';
import '../../core/theme/app_theme.dart';
import '../../presentation/providers/family_providers.dart';
import '../../shared/formatters.dart';

/// Reports tab: summary, JSON backup export/import.
class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totals = ref.watch(familyTotalsProvider);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  AppStrings.grandTotals,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                _line(context, AppStrings.dailyPeriod, totals.dailyIncome, totals.dailyExpense, totals.dailyNet),
                const Divider(height: 24),
                _line(context, AppStrings.monthlyPeriod, totals.monthlyIncome, totals.monthlyExpense, totals.monthlyNet),
                const Divider(height: 24),
                _line(context, AppStrings.yearlyPeriod, totals.yearlyIncome, totals.yearlyExpense, totals.yearlyNet),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () => _export(context, ref),
          icon: const Icon(Icons.upload_file_outlined),
          label: const Text(AppStrings.exportBackup),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => _showImportDialog(context),
          icon: const Icon(Icons.download_outlined),
          label: const Text(AppStrings.importBackup),
        ),
      ],
    );
  }

  Widget _line(
    BuildContext context,
    String period,
    double inc,
    double exp,
    double net,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(period, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(
          'ဝင်ငွေ: ${formatMoney(inc)}',
          style: TextStyle(color: AppTheme.incomeGreen, fontSize: 16),
        ),
        Text(
          'ကုန်ကျငွေ: ${formatMoney(exp)}',
          style: TextStyle(color: AppTheme.expenseRed, fontSize: 16),
        ),
        Text(
          'အကျိုးအမြတ်/အရှုံး: ${formatMoney(net.abs())}',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    try {
      final json = await ref.read(familyRepositoryProvider).exportJson();
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/family_finance_backup.json');
      await file.writeAsString(json);
      await Share.shareXFiles(
        [XFile(file.path)],
        text: AppStrings.exportBackup,
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppStrings.errorOccurred}: $e')),
        );
      }
    }
  }

  void _showImportDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => const _ImportBackupDialog(),
    );
  }
}

class _ImportBackupDialog extends ConsumerStatefulWidget {
  const _ImportBackupDialog();

  @override
  ConsumerState<_ImportBackupDialog> createState() => _ImportBackupDialogState();
}

class _ImportBackupDialogState extends ConsumerState<_ImportBackupDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppStrings.importBackup),
      content: SingleChildScrollView(
        child: TextField(
          controller: _controller,
          maxLines: 12,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: AppStrings.pasteJsonHint,
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(AppStrings.cancel),
        ),
        FilledButton(
          onPressed: () async {
            final text = _controller.text.trim();
            Navigator.pop(context);
            try {
              await ref.read(familyRepositoryProvider).importJson(text);
              ref.invalidate(familyMembersStreamProvider);
              ref.invalidate(onboardingCompleteProvider);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('ဘက်အပ် ထည့်သွင်းပြီးပါပြီ')),
                );
              }
            } catch (e) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${AppStrings.errorOccurred}: $e')),
                );
              }
            }
          },
          child: const Text(AppStrings.import),
        ),
      ],
    );
  }
}
