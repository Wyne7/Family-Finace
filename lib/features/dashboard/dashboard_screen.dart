import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/app_strings.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/models/family_member.dart';
import '../../domain/models/family_totals.dart';
import '../../presentation/providers/family_providers.dart';
import '../../shared/formatters.dart';
import '../../shared/widgets/amount_badge.dart';
import '../../shared/widgets/async_value_widget.dart';

/// Home tab: totals, member breakdown, pie and bar charts.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final membersAsync = ref.watch(familyMembersStreamProvider);
    final totals = ref.watch(familyTotalsProvider);

    return AsyncValueWidget<List<FamilyMember>>(
      value: membersAsync,
      data: (context, members) {
        return RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(familyMembersStreamProvider);
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _SummaryCard(totals: totals),
              const SizedBox(height: 16),
              _PieSection(totals: totals),
              const SizedBox(height: 16),
              _BarSection(totals: totals),
              const SizedBox(height: 16),
              Text(
                '${AppStrings.totalMembers}: ${members.length}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (members.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    AppStrings.noMembers,
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                )
              else
                ...members.map((m) => _MemberTile(member: m)),
            ],
          ),
        );
      },
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.totals});

  final FamilyTotals totals;

  @override
  Widget build(BuildContext context) {
    final net = totals.monthlyNet;
    final netLabel = net >= 0 ? AppStrings.netProfit : AppStrings.netLoss;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(AppStrings.grandTotals, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            AmountBadge(
              label: AppStrings.dailyIncomeLabel,
              amount: totals.dailyIncome,
              isIncome: true,
            ),
            AmountBadge(
              label: AppStrings.dailyExpenseLabel,
              amount: totals.dailyExpense,
              isIncome: false,
            ),
            const Divider(height: 24),
            AmountBadge(
              label: AppStrings.monthlyIncomeLabel,
              amount: totals.monthlyIncome,
              isIncome: true,
            ),
            AmountBadge(
              label: AppStrings.monthlyExpenseLabel,
              amount: totals.monthlyExpense,
              isIncome: false,
            ),
            const Divider(height: 24),
            AmountBadge(
              label: AppStrings.yearlyIncomeLabel,
              amount: totals.yearlyIncome,
              isIncome: true,
            ),
            AmountBadge(
              label: AppStrings.yearlyExpenseLabel,
              amount: totals.yearlyExpense,
              isIncome: false,
            ),
            const SizedBox(height: 12),
            Text(
              '$netLabel: ${formatMoney(net.abs())}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: net >= 0 ? AppTheme.incomeGreen : AppTheme.expenseRed,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _PieSection extends StatelessWidget {
  const _PieSection({required this.totals});

  final FamilyTotals totals;

  @override
  Widget build(BuildContext context) {
    final inc = totals.monthlyIncome;
    final exp = totals.monthlyExpense;
    final sum = inc + exp;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.incomeVsExpensePie,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              '(${AppStrings.monthlyPeriod})',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: sum <= 0
                  ? Center(
                      child: Text(
                        AppStrings.noMembers,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    )
                  : PieChart(
                      PieChartData(
                        sectionsSpace: 2,
                        centerSpaceRadius: 40,
                        sections: [
                          PieChartSectionData(
                            color: AppTheme.incomeGreen,
                            value: inc,
                            title: '${formatMoney(inc)}\nဝင်ငွေ',
                            radius: 52,
                            titleStyle: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          PieChartSectionData(
                            color: AppTheme.expenseRed,
                            value: exp,
                            title: '${formatMoney(exp)}\nကုန်ကျ',
                            radius: 52,
                            titleStyle: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BarSection extends StatelessWidget {
  const _BarSection({required this.totals});

  final FamilyTotals totals;

  @override
  Widget build(BuildContext context) {
    final groups = [
      (totals.dailyIncome, totals.dailyExpense),
      (totals.monthlyIncome, totals.monthlyExpense),
      (totals.yearlyIncome, totals.yearlyExpense),
    ];
    final maxY = [
      for (final g in groups) ...[g.$1, g.$2],
    ].fold<double>(0, (a, b) => a > b ? a : b);
    final cap = maxY <= 0 ? 1.0 : maxY * 1.15;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
        child: Column(
          children: [
            Text(
              AppStrings.periodComparisonBars,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: BarChart(
                BarChartData(
                  maxY: cap,
                  alignment: BarChartAlignment.spaceAround,
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 32,
                        getTitlesWidget: (v, m) {
                          const labels = [
                            AppStrings.dailyPeriod,
                            AppStrings.monthlyPeriod,
                            AppStrings.yearlyPeriod,
                          ];
                          final i = v.toInt();
                          if (i < 0 || i >= labels.length) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              labels[i],
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 44,
                        getTitlesWidget: (v, m) => Text(
                          formatMoney(v),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(show: true, drawVerticalLine: false),
                  barGroups: [
                    for (var i = 0; i < groups.length; i++)
                      BarChartGroupData(
                        x: i,
                        groupVertically: false,
                        barsSpace: 8,
                        barRods: [
                          BarChartRodData(
                            toY: groups[i].$1,
                            color: AppTheme.incomeGreen,
                            width: 14,
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                          ),
                          BarChartRodData(
                            toY: groups[i].$2,
                            color: AppTheme.expenseRed,
                            width: 14,
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _Legend(color: AppTheme.incomeGreen, text: 'ဝင်ငွေ'),
                const SizedBox(width: 24),
                _Legend(color: AppTheme.expenseRed, text: 'ကုန်ကျငွေ'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.text});

  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)),
        ),
        const SizedBox(width: 6),
        Text(text, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _MemberTile extends StatelessWidget {
  const _MemberTile({required this.member});

  final FamilyMember member;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ExpansionTile(
        title: Text(member.name, style: Theme.of(context).textTheme.titleMedium),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          AmountBadge(label: AppStrings.dailyIncomeLabel, amount: member.dailyIncome, isIncome: true),
          AmountBadge(label: AppStrings.dailyExpenseLabel, amount: member.dailyExpense, isIncome: false),
          const Divider(),
          AmountBadge(label: AppStrings.monthlyIncomeLabel, amount: member.monthlyIncome, isIncome: true),
          AmountBadge(label: AppStrings.monthlyExpenseLabel, amount: member.monthlyExpense, isIncome: false),
          const Divider(),
          AmountBadge(label: AppStrings.yearlyIncomeLabel, amount: member.yearlyIncome, isIncome: true),
          AmountBadge(label: AppStrings.yearlyExpenseLabel, amount: member.yearlyExpense, isIncome: false),
        ],
      ),
    );
  }
}
