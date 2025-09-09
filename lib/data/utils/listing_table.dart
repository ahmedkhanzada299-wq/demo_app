import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'dart:convert';

class Listings extends Table {
  TextColumn get id => text()
      .clientDefault(() => const Uuid().v4())();

  TextColumn get itemName => text().named('item_name')();
  TextColumn get description => text()();
  RealColumn get price => real()();
  TextColumn get category => text()();
  TextColumn get condition => text()();
  TextColumn get location => text()();
  TextColumn get material => text()();
  TextColumn get color => text()();
  TextColumn get note => text().nullable()();
  BoolColumn get isNegotiable =>
      boolean().withDefault(const Constant(false)).named('is_negotiable')();
  TextColumn get images => text().map(const StringListConverter())();

  @override
  Set<Column> get primaryKey => {id};
}

class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) {
    if (fromDb.isEmpty) return [];
    return List<String>.from(jsonDecode(fromDb));
  }

  @override
  String toSql(List<String> value) {
    return jsonEncode(value);
  }
}
