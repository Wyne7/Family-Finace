import 'family_member.dart';

/// Aggregated figures for the whole family (sums of per-member daily amounts
/// scaled consistently with [FamilyMember] getters).
class FamilyTotals {
  const FamilyTotals({
    required this.memberCount,
    required this.dailyIncome,
    required this.dailyExpense,
    required this.monthlyIncome,
    required this.monthlyExpense,
    required this.yearlyIncome,
    required this.yearlyExpense,
  });

  final int memberCount;
  final double dailyIncome;
  final double dailyExpense;
  final double monthlyIncome;
  final double monthlyExpense;
  final double yearlyIncome;
  final double yearlyExpense;

  double get dailyNet => dailyIncome - dailyExpense;
  double get monthlyNet => monthlyIncome - monthlyExpense;
  double get yearlyNet => yearlyIncome - yearlyExpense;

  factory FamilyTotals.empty() => const FamilyTotals(
        memberCount: 0,
        dailyIncome: 0,
        dailyExpense: 0,
        monthlyIncome: 0,
        monthlyExpense: 0,
        yearlyIncome: 0,
        yearlyExpense: 0,
      );

  factory FamilyTotals.fromMembers(List<FamilyMember> members) {
    var di = 0.0;
    var de = 0.0;
    for (final m in members) {
      di += m.dailyIncome;
      de += m.dailyExpense;
    }
    return FamilyTotals(
      memberCount: members.length,
      dailyIncome: di,
      dailyExpense: de,
      monthlyIncome: di * 30,
      monthlyExpense: de * 30,
      yearlyIncome: di * 365,
      yearlyExpense: de * 365,
    );
  }
}
