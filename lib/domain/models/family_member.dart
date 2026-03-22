/// Pure domain model — no database or framework types.
///
/// Monthly/yearly figures follow the product rule: daily × 30 / × 365.
class FamilyMember {
  const FamilyMember({
    required this.id,
    required this.name,
    required this.dailyIncome,
    required this.dailyExpense,
  });

  /// Isar auto-increment id (0 = not yet persisted).
  final int id;
  final String name;
  final double dailyIncome;
  final double dailyExpense;

  double get monthlyIncome => dailyIncome * 30;
  double get yearlyIncome => dailyIncome * 365;
  double get monthlyExpense => dailyExpense * 30;
  double get yearlyExpense => dailyExpense * 365;

  /// Net for the member for a given period could be derived by UI; we expose daily net.
  double get dailyNet => dailyIncome - dailyExpense;

  FamilyMember copyWith({
    int? id,
    String? name,
    double? dailyIncome,
    double? dailyExpense,
  }) {
    return FamilyMember(
      id: id ?? this.id,
      name: name ?? this.name,
      dailyIncome: dailyIncome ?? this.dailyIncome,
      dailyExpense: dailyExpense ?? this.dailyExpense,
    );
  }
}
