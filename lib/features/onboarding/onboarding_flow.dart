import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/app_strings.dart';
import '../../core/constants.dart';
import '../../domain/models/family_member.dart';
import '../../presentation/providers/family_providers.dart';

/// First-run flow: family size (1–10), then per-member daily income/expense.
class OnboardingFlow extends ConsumerStatefulWidget {
  const OnboardingFlow({super.key});

  @override
  ConsumerState<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends ConsumerState<OnboardingFlow> {
  int _step = 0;
  int _count = kMinFamilyMembers;
  final _formKey = GlobalKey<FormState>();

  List<TextEditingController>? _names;
  List<TextEditingController>? _incomes;
  List<TextEditingController>? _expenses;

  @override
  void dispose() {
    _disposeControllers();
    super.dispose();
  }

  void _disposeControllers() {
    if (_names != null) {
      for (final c in _names!) {
        c.dispose();
      }
      for (final c in _incomes!) {
        c.dispose();
      }
      for (final c in _expenses!) {
        c.dispose();
      }
      _names = null;
      _incomes = null;
      _expenses = null;
    }
  }

  void _allocControllers() {
    _disposeControllers();
    _names = List.generate(_count, (_) => TextEditingController());
    _incomes = List.generate(_count, (_) => TextEditingController(text: '0'));
    _expenses = List.generate(_count, (_) => TextEditingController(text: '0'));
  }

  Future<void> _submit() async {
    if (_step == 0) {
      setState(() {
        _step = 1;
        _allocControllers();
      });
      return;
    }

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final repo = ref.read(familyRepositoryProvider);
    try {
      for (var i = 0; i < _count; i++) {
        final name = _names![i].text.trim();
        final di = double.tryParse(_incomes![i].text.replaceAll(',', '')) ?? 0;
        final de = double.tryParse(_expenses![i].text.replaceAll(',', '')) ?? 0;
        await repo.addMember(
          FamilyMember(
            id: 0,
            name: name,
            dailyIncome: di,
            dailyExpense: de,
          ),
        );
      }
      await repo.setOnboardingComplete(true);
      ref.invalidate(onboardingCompleteProvider);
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
    return Scaffold(
      appBar: AppBar(
        title: Text(_step == 0 ? AppStrings.appTitle : AppStrings.memberDetailsTitle),
        leading: _step == 1
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  setState(() {
                    _step = 0;
                    _disposeControllers();
                  });
                },
              )
            : null,
      ),
      body: _step == 0 ? _buildCountStep() : _buildMemberStep(),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: _submit,
            child: Text(_step == 0 ? AppStrings.next : AppStrings.finish),
          ),
        ),
      ),
    );
  }

  Widget _buildCountStep() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            AppStrings.onboardingHeadline,
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            AppStrings.onboardingHint,
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Text(
            AppStrings.totalMembers,
            style: Theme.of(context).textTheme.titleSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: List.generate(
              kMaxFamilyMembers - kMinFamilyMembers + 1,
              (i) {
                final n = kMinFamilyMembers + i;
                return ChoiceChip(
                  label: Text('$n'),
                  selected: _count == n,
                  onSelected: (_) => setState(() => _count = n),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemberStep() {
    final names = _names!;
    final incomes = _incomes!;
    final expenses = _expenses!;
    return Form(
      key: _formKey,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _count,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    '${AppStrings.memberNameLabel} (${index + 1})',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: names[index],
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
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: incomes[index],
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: AppStrings.dailyIncomeLabel,
                    ),
                    validator: _amountValidator,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: expenses[index],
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
          );
        },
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
