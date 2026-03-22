import '../../domain/models/family_member.dart';
import '../models/family_member_isar.dart';

FamilyMember familyMemberFromIsar(FamilyMemberIsar e) {
  return FamilyMember(
    id: e.id,
    name: e.name,
    dailyIncome: e.dailyIncome,
    dailyExpense: e.dailyExpense,
  );
}

FamilyMemberIsar familyMemberToIsar(FamilyMember m) {
  final e = FamilyMemberIsar()
    ..name = m.name
    ..dailyIncome = m.dailyIncome
    ..dailyExpense = m.dailyExpense;
  if (m.id != 0) {
    e.id = m.id;
  }
  return e;
}
