import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/app_strings.dart';
import '../../domain/models/family_member.dart';
import '../../presentation/providers/family_providers.dart';
import '../../shared/formatters.dart';
import '../../shared/widgets/async_value_widget.dart';
import 'member_edit_screen.dart';

/// Members tab: list, add, edit, delete.
class MembersScreen extends ConsumerWidget {
  const MembersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(familyMembersStreamProvider);

    return Scaffold(
      body: AsyncValueWidget<List<FamilyMember>>(
        value: async,
        data: (context, members) {
          if (members.isEmpty) {
            return Center(
              child: Text(
                AppStrings.noMembers,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: members.length,
            itemBuilder: (context, index) {
              final m = members[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(m.name, style: Theme.of(context).textTheme.titleMedium),
                  subtitle: Text(
                    '${AppStrings.dailyIncomeLabel}: ${formatMoney(m.dailyIncome)} · '
                    '${AppStrings.dailyExpenseLabel}: ${formatMoney(m.dailyExpense)}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit_outlined),
                        onPressed: () async {
                          await Navigator.of(context).push<void>(
                            MaterialPageRoute(
                              builder: (_) => MemberEditScreen(member: m),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _confirmDelete(context, ref, m),
                      ),
                    ],
                  ),
                  onTap: () async {
                    await Navigator.of(context).push<void>(
                      MaterialPageRoute(
                        builder: (_) => MemberEditScreen(member: m),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.of(context).push<void>(
            MaterialPageRoute(
              builder: (_) => const MemberEditScreen(),
            ),
          );
        },
        icon: const Icon(Icons.person_add_outlined),
        label: const Text(AppStrings.addMember),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    FamilyMember m,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(AppStrings.deleteMember),
        content: const Text(AppStrings.confirmDelete),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text(AppStrings.deleteMember),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) {
      return;
    }
    try {
      await ref.read(familyRepositoryProvider).deleteMember(m.id);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppStrings.errorOccurred}: $e')),
        );
      }
    }
  }
}
