// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'family_member_isar.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetFamilyMemberIsarCollection on Isar {
  IsarCollection<FamilyMemberIsar> get familyMemberIsars => this.collection();
}

const FamilyMemberIsarSchema = CollectionSchema(
  name: r'FamilyMemberIsar',
  id: 5833604608200209676,
  properties: {
    r'dailyExpense': PropertySchema(
      id: 0,
      name: r'dailyExpense',
      type: IsarType.double,
    ),
    r'dailyIncome': PropertySchema(
      id: 1,
      name: r'dailyIncome',
      type: IsarType.double,
    ),
    r'name': PropertySchema(
      id: 2,
      name: r'name',
      type: IsarType.string,
    )
  },
  estimateSize: _familyMemberIsarEstimateSize,
  serialize: _familyMemberIsarSerialize,
  deserialize: _familyMemberIsarDeserialize,
  deserializeProp: _familyMemberIsarDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _familyMemberIsarGetId,
  getLinks: _familyMemberIsarGetLinks,
  attach: _familyMemberIsarAttach,
  version: '3.1.0+1',
);

int _familyMemberIsarEstimateSize(
  FamilyMemberIsar object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.name.length * 3;
  return bytesCount;
}

void _familyMemberIsarSerialize(
  FamilyMemberIsar object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.dailyExpense);
  writer.writeDouble(offsets[1], object.dailyIncome);
  writer.writeString(offsets[2], object.name);
}

FamilyMemberIsar _familyMemberIsarDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = FamilyMemberIsar();
  object.dailyExpense = reader.readDouble(offsets[0]);
  object.dailyIncome = reader.readDouble(offsets[1]);
  object.id = id;
  object.name = reader.readString(offsets[2]);
  return object;
}

P _familyMemberIsarDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readDouble(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _familyMemberIsarGetId(FamilyMemberIsar object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _familyMemberIsarGetLinks(FamilyMemberIsar object) {
  return [];
}

void _familyMemberIsarAttach(
    IsarCollection<dynamic> col, Id id, FamilyMemberIsar object) {
  object.id = id;
}

extension FamilyMemberIsarQueryWhereSort
    on QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QWhere> {
  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension FamilyMemberIsarQueryWhere
    on QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QWhereClause> {
  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension FamilyMemberIsarQueryFilter
    on QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QFilterCondition> {
  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      dailyExpenseEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dailyExpense',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      dailyExpenseGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dailyExpense',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      dailyExpenseLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dailyExpense',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      dailyExpenseBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dailyExpense',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      dailyIncomeEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dailyIncome',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      dailyIncomeGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dailyIncome',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      dailyIncomeLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dailyIncome',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      dailyIncomeBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dailyIncome',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'name',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      nameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      nameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterFilterCondition>
      nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'name',
        value: '',
      ));
    });
  }
}

extension FamilyMemberIsarQueryObject
    on QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QFilterCondition> {}

extension FamilyMemberIsarQueryLinks
    on QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QFilterCondition> {}

extension FamilyMemberIsarQuerySortBy
    on QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QSortBy> {
  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy>
      sortByDailyExpense() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyExpense', Sort.asc);
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy>
      sortByDailyExpenseDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyExpense', Sort.desc);
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy>
      sortByDailyIncome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyIncome', Sort.asc);
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy>
      sortByDailyIncomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyIncome', Sort.desc);
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy>
      sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }
}

extension FamilyMemberIsarQuerySortThenBy
    on QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QSortThenBy> {
  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy>
      thenByDailyExpense() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyExpense', Sort.asc);
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy>
      thenByDailyExpenseDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyExpense', Sort.desc);
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy>
      thenByDailyIncome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyIncome', Sort.asc);
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy>
      thenByDailyIncomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyIncome', Sort.desc);
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QAfterSortBy>
      thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }
}

extension FamilyMemberIsarQueryWhereDistinct
    on QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QDistinct> {
  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QDistinct>
      distinctByDailyExpense() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dailyExpense');
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QDistinct>
      distinctByDailyIncome() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dailyIncome');
    });
  }

  QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QDistinct> distinctByName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }
}

extension FamilyMemberIsarQueryProperty
    on QueryBuilder<FamilyMemberIsar, FamilyMemberIsar, QQueryProperty> {
  QueryBuilder<FamilyMemberIsar, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<FamilyMemberIsar, double, QQueryOperations>
      dailyExpenseProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dailyExpense');
    });
  }

  QueryBuilder<FamilyMemberIsar, double, QQueryOperations>
      dailyIncomeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dailyIncome');
    });
  }

  QueryBuilder<FamilyMemberIsar, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }
}
