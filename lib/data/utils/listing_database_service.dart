import 'package:drift/drift.dart';
import 'app_database.dart';
import '../model/listing_model.dart';

class ListingDatabaseService {
  final AppDatabase _database;

  ListingDatabaseService(this._database);

  /// Convert Freezed model -> Drift Companion
  ListingsCompanion _toCompanion(ListingModel listing) {
    return ListingsCompanion(
      id: listing.id == null ? const Value.absent() : Value(listing.id!),
      itemName: Value(listing.itemName),
      description: Value(listing.description),
      price: Value(listing.price),
      category: Value(listing.category),
      condition: Value(listing.condition),
      location: Value(listing.location),
      material: Value(listing.material),
      color: Value(listing.color),
      note: listing.note == null ? const Value.absent() : Value(listing.note!),
      isNegotiable: Value(listing.isNegotiable),
      images: Value(listing.images),
    );
  }

  /// Convert Drift row -> Freezed model
  ListingModel _fromData(Listing row) {
    return ListingModel(
      id: row.id,
      itemName: row.itemName,
      description: row.description,
      price: row.price,
      category: row.category,
      condition: row.condition,
      location: row.location,
      material: row.material,
      color: row.color,
      note: row.note,
      isNegotiable: row.isNegotiable,
      images: row.images,
    );
  }

  /// Create / Insert
  Future<void> create(ListingModel item) async {
    await _database.into(_database.listings).insert(
      _toCompanion(item),
      mode: InsertMode.insertOrReplace,
    );
  }

  /// Find all listings
  Future<List<ListingModel>> findAll() async {
    final rows = await _database.select(_database.listings).get();
    return rows.map((row) => _fromData(row)).toList();
  }

  /// Find by ID
  Future<ListingModel?> findByID(String id) async {
    final row = await (_database.select(_database.listings)
      ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    return _fromData(row);
  }

  /// Update a listing
  Future<void> update(String id, ListingModel updatedItem) async {
    await (_database.update(_database.listings)
      ..where((tbl) => tbl.id.equals(id)))
        .write(_toCompanion(updatedItem));
  }

  /// Delete a listing
  Future<void> delete(String id) async {
    await (_database.delete(_database.listings)..where((tbl) => tbl.id.equals(id))).go();
  }

  /// Delete all listings
  Future<void> deleteAll() async {
    await _database.delete(_database.listings).go();
  }
}
