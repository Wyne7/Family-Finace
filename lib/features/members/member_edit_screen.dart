import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/app_strings.dart';
import '../../domain/models/family_member.dart';
import '../../presentation/providers/family_providers.dart';

/// Add (member == null) or edit an existing family member.
class MemberEditScreen extends ConsumerStatefulWidget {
  const MemberEditScreen({super.key, this.member});

  final FamilyMember? member;

  @override
  ConsumerState<MemberEditScreen> createState() => _MemberEditScreenState();
}

class _MemberEditScreenState extends ConsumerState<MemberEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _income;
  late final TextEditingController _expense;

  @override
  void initState() {
    super.initState();
    final m = widget.member;
    _name = TextEditingController(text: m?.name ?? '');
    _income = TextEditingController(
      text: m != null ? '${m.dailyIncome}' : '0',
    );
    _expense = TextEditingController(
      text: m != null ? '${m.dailyExpense}' : '0',
    );
  }

  @override
  void dispose() {
    _name.dispose();
    _income.dispose();
    _expense.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final repo = ref.read(familyRepositoryProvider);
    final di = double.tryParse(_income.text.replaceAll(',', '')) ?? 0;
    final de = double.tryParse(_expense.text.replaceAll(',', '')) ?? 0;
    final member = FamilyMember(
      id: widget.member?.id ?? 0,
      name: _name.text.trim(),
      dailyIncome: di,
      dailyExpense: de,
    );
    try {
      if (widget.member == null) {
        await repo.addMember(member);
      } else {
        await repo.updateMember(member);
      }
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppStrings.errorOccurred}: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isNew = widget.member == null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isNew ? AppStrings.addMember : AppStrings.editMember),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: AppStrings.memberNameLabel,
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return AppStrings.validationName;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _income,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: AppStrings.dailyIncomeLabel,
              ),
              validator: _amountValidator,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _expense,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: AppStrings.dailyExpenseLabel,
              ),
              validator: _amountValidator,
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: _save,
            child: const Text(AppStrings.save),
          ),
        ),
      ),
    );
  }

  String? _amountValidator(String? v) {
    if (v == null || v.trim().isEmpty) {
      return AppStrings.validationAmount;
    }
    final n = double.tryParse(v.replaceAll(',', ''));
    if (n == null || n < 0) {
      return AppStrings.validationAmount;
    }
    return null;
  }
}
