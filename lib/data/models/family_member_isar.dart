import 'package:isar/isar.dart';

part 'family_member_isar.g.dart';

/// Isar persistence model — maps to [FamilyMember] in the repository.
@collection
class FamilyMemberIsar {
  Id id = Isar.autoIncrement;

  late String name;
  late double dailyIncome;
  late double dailyExpense;
}
