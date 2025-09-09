// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ListingsTable extends Listings with TableInfo<$ListingsTable, Listing> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _materialMeta = const VerificationMeta(
    'material',
  );
  @override
  late final GeneratedColumn<String> material = GeneratedColumn<String>(
    'material',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isNegotiableMeta = const VerificationMeta(
    'isNegotiable',
  );
  @override
  late final GeneratedColumn<bool> isNegotiable = GeneratedColumn<bool>(
    'is_negotiable',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_negotiable" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> images =
      GeneratedColumn<String>(
        'images',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($ListingsTable.$converterimages);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemName,
    description,
    price,
    category,
    condition,
    location,
    material,
    color,
    note,
    isNegotiable,
    images,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Listing> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    } else if (isInserting) {
      context.missing(_conditionMeta);
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    } else if (isInserting) {
      context.missing(_locationMeta);
    }
    if (data.containsKey('material')) {
      context.handle(
        _materialMeta,
        material.isAcceptableOrUnknown(data['material']!, _materialMeta),
      );
    } else if (isInserting) {
      context.missing(_materialMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('is_negotiable')) {
      context.handle(
        _isNegotiableMeta,
        isNegotiable.isAcceptableOrUnknown(
          data['is_negotiable']!,
          _isNegotiableMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Listing map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Listing(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      )!,
      material: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}material'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      isNegotiable: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_negotiable'],
      )!,
      images: $ListingsTable.$converterimages.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}images'],
        )!,
      ),
    );
  }

  @override
  $ListingsTable createAlias(String alias) {
    return $ListingsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterimages =
      const StringListConverter();
}

class Listing extends DataClass implements Insertable<Listing> {
  final String id;
  final String itemName;
  final String description;
  final double price;
  final String category;
  final String condition;
  final String location;
  final String material;
  final String color;
  final String? note;
  final bool isNegotiable;
  final List<String> images;
  const Listing({
    required this.id,
    required this.itemName,
    required this.description,
    required this.price,
    required this.category,
    required this.condition,
    required this.location,
    required this.material,
    required this.color,
    this.note,
    required this.isNegotiable,
    required this.images,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['item_name'] = Variable<String>(itemName);
    map['description'] = Variable<String>(description);
    map['price'] = Variable<double>(price);
    map['category'] = Variable<String>(category);
    map['condition'] = Variable<String>(condition);
    map['location'] = Variable<String>(location);
    map['material'] = Variable<String>(material);
    map['color'] = Variable<String>(color);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['is_negotiable'] = Variable<bool>(isNegotiable);
    {
      map['images'] = Variable<String>(
        $ListingsTable.$converterimages.toSql(images),
      );
    }
    return map;
  }

  ListingsCompanion toCompanion(bool nullToAbsent) {
    return ListingsCompanion(
      id: Value(id),
      itemName: Value(itemName),
      description: Value(description),
      price: Value(price),
      category: Value(category),
      condition: Value(condition),
      location: Value(location),
      material: Value(material),
      color: Value(color),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      isNegotiable: Value(isNegotiable),
      images: Value(images),
    );
  }

  factory Listing.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Listing(
      id: serializer.fromJson<String>(json['id']),
      itemName: serializer.fromJson<String>(json['itemName']),
      description: serializer.fromJson<String>(json['description']),
      price: serializer.fromJson<double>(json['price']),
      category: serializer.fromJson<String>(json['category']),
      condition: serializer.fromJson<String>(json['condition']),
      location: serializer.fromJson<String>(json['location']),
      material: serializer.fromJson<String>(json['material']),
      color: serializer.fromJson<String>(json['color']),
      note: serializer.fromJson<String?>(json['note']),
      isNegotiable: serializer.fromJson<bool>(json['isNegotiable']),
      images: serializer.fromJson<List<String>>(json['images']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'itemName': serializer.toJson<String>(itemName),
      'description': serializer.toJson<String>(description),
      'price': serializer.toJson<double>(price),
      'category': serializer.toJson<String>(category),
      'condition': serializer.toJson<String>(condition),
      'location': serializer.toJson<String>(location),
      'material': serializer.toJson<String>(material),
      'color': serializer.toJson<String>(color),
      'note': serializer.toJson<String?>(note),
      'isNegotiable': serializer.toJson<bool>(isNegotiable),
      'images': serializer.toJson<List<String>>(images),
    };
  }

  Listing copyWith({
    String? id,
    String? itemName,
    String? description,
    double? price,
    String? category,
    String? condition,
    String? location,
    String? material,
    String? color,
    Value<String?> note = const Value.absent(),
    bool? isNegotiable,
    List<String>? images,
  }) => Listing(
    id: id ?? this.id,
    itemName: itemName ?? this.itemName,
    description: description ?? this.description,
    price: price ?? this.price,
    category: category ?? this.category,
    condition: condition ?? this.condition,
    location: location ?? this.location,
    material: material ?? this.material,
    color: color ?? this.color,
    note: note.present ? note.value : this.note,
    isNegotiable: isNegotiable ?? this.isNegotiable,
    images: images ?? this.images,
  );
  Listing copyWithCompanion(ListingsCompanion data) {
    return Listing(
      id: data.id.present ? data.id.value : this.id,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      description: data.description.present
          ? data.description.value
          : this.description,
      price: data.price.present ? data.price.value : this.price,
      category: data.category.present ? data.category.value : this.category,
      condition: data.condition.present ? data.condition.value : this.condition,
      location: data.location.present ? data.location.value : this.location,
      material: data.material.present ? data.material.value : this.material,
      color: data.color.present ? data.color.value : this.color,
      note: data.note.present ? data.note.value : this.note,
      isNegotiable: data.isNegotiable.present
          ? data.isNegotiable.value
          : this.isNegotiable,
      images: data.images.present ? data.images.value : this.images,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Listing(')
          ..write('id: $id, ')
          ..write('itemName: $itemName, ')
          ..write('description: $description, ')
          ..write('price: $price, ')
          ..write('category: $category, ')
          ..write('condition: $condition, ')
          ..write('location: $location, ')
          ..write('material: $material, ')
          ..write('color: $color, ')
          ..write('note: $note, ')
          ..write('isNegotiable: $isNegotiable, ')
          ..write('images: $images')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    itemName,
    description,
    price,
    category,
    condition,
    location,
    material,
    color,
    note,
    isNegotiable,
    images,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Listing &&
          other.id == this.id &&
          other.itemName == this.itemName &&
          other.description == this.description &&
          other.price == this.price &&
          other.category == this.category &&
          other.condition == this.condition &&
          other.location == this.location &&
          other.material == this.material &&
          other.color == this.color &&
          other.note == this.note &&
          other.isNegotiable == this.isNegotiable &&
          other.images == this.images);
}

class ListingsCompanion extends UpdateCompanion<Listing> {
  final Value<String> id;
  final Value<String> itemName;
  final Value<String> description;
  final Value<double> price;
  final Value<String> category;
  final Value<String> condition;
  final Value<String> location;
  final Value<String> material;
  final Value<String> color;
  final Value<String?> note;
  final Value<bool> isNegotiable;
  final Value<List<String>> images;
  final Value<int> rowid;
  const ListingsCompanion({
    this.id = const Value.absent(),
    this.itemName = const Value.absent(),
    this.description = const Value.absent(),
    this.price = const Value.absent(),
    this.category = const Value.absent(),
    this.condition = const Value.absent(),
    this.location = const Value.absent(),
    this.material = const Value.absent(),
    this.color = const Value.absent(),
    this.note = const Value.absent(),
    this.isNegotiable = const Value.absent(),
    this.images = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ListingsCompanion.insert({
    this.id = const Value.absent(),
    required String itemName,
    required String description,
    required double price,
    required String category,
    required String condition,
    required String location,
    required String material,
    required String color,
    this.note = const Value.absent(),
    this.isNegotiable = const Value.absent(),
    required List<String> images,
    this.rowid = const Value.absent(),
  }) : itemName = Value(itemName),
       description = Value(description),
       price = Value(price),
       category = Value(category),
       condition = Value(condition),
       location = Value(location),
       material = Value(material),
       color = Value(color),
       images = Value(images);
  static Insertable<Listing> custom({
    Expression<String>? id,
    Expression<String>? itemName,
    Expression<String>? description,
    Expression<double>? price,
    Expression<String>? category,
    Expression<String>? condition,
    Expression<String>? location,
    Expression<String>? material,
    Expression<String>? color,
    Expression<String>? note,
    Expression<bool>? isNegotiable,
    Expression<String>? images,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemName != null) 'item_name': itemName,
      if (description != null) 'description': description,
      if (price != null) 'price': price,
      if (category != null) 'category': category,
      if (condition != null) 'condition': condition,
      if (location != null) 'location': location,
      if (material != null) 'material': material,
      if (color != null) 'color': color,
      if (note != null) 'note': note,
      if (isNegotiable != null) 'is_negotiable': isNegotiable,
      if (images != null) 'images': images,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ListingsCompanion copyWith({
    Value<String>? id,
    Value<String>? itemName,
    Value<String>? description,
    Value<double>? price,
    Value<String>? category,
    Value<String>? condition,
    Value<String>? location,
    Value<String>? material,
    Value<String>? color,
    Value<String?>? note,
    Value<bool>? isNegotiable,
    Value<List<String>>? images,
    Value<int>? rowid,
  }) {
    return ListingsCompanion(
      id: id ?? this.id,
      itemName: itemName ?? this.itemName,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      condition: condition ?? this.condition,
      location: location ?? this.location,
      material: material ?? this.material,
      color: color ?? this.color,
      note: note ?? this.note,
      isNegotiable: isNegotiable ?? this.isNegotiable,
      images: images ?? this.images,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (material.present) {
      map['material'] = Variable<String>(material.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (isNegotiable.present) {
      map['is_negotiable'] = Variable<bool>(isNegotiable.value);
    }
    if (images.present) {
      map['images'] = Variable<String>(
        $ListingsTable.$converterimages.toSql(images.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListingsCompanion(')
          ..write('id: $id, ')
          ..write('itemName: $itemName, ')
          ..write('description: $description, ')
          ..write('price: $price, ')
          ..write('category: $category, ')
          ..write('condition: $condition, ')
          ..write('location: $location, ')
          ..write('material: $material, ')
          ..write('color: $color, ')
          ..write('note: $note, ')
          ..write('isNegotiable: $isNegotiable, ')
          ..write('images: $images, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ListingsTable listings = $ListingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [listings];
}

typedef $$ListingsTableCreateCompanionBuilder =
    ListingsCompanion Function({
      Value<String> id,
      required String itemName,
      required String description,
      required double price,
      required String category,
      required String condition,
      required String location,
      required String material,
      required String color,
      Value<String?> note,
      Value<bool> isNegotiable,
      required List<String> images,
      Value<int> rowid,
    });
typedef $$ListingsTableUpdateCompanionBuilder =
    ListingsCompanion Function({
      Value<String> id,
      Value<String> itemName,
      Value<String> description,
      Value<double> price,
      Value<String> category,
      Value<String> condition,
      Value<String> location,
      Value<String> material,
      Value<String> color,
      Value<String?> note,
      Value<bool> isNegotiable,
      Value<List<String>> images,
      Value<int> rowid,
    });

class $$ListingsTableFilterComposer
    extends Composer<_$AppDatabase, $ListingsTable> {
  $$ListingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get material => $composableBuilder(
    column: $table.material,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isNegotiable => $composableBuilder(
    column: $table.isNegotiable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get images => $composableBuilder(
    column: $table.images,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$ListingsTableOrderingComposer
    extends Composer<_$AppDatabase, $ListingsTable> {
  $$ListingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get material => $composableBuilder(
    column: $table.material,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isNegotiable => $composableBuilder(
    column: $table.isNegotiable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get images => $composableBuilder(
    column: $table.images,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ListingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListingsTable> {
  $$ListingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<String> get material =>
      $composableBuilder(column: $table.material, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get isNegotiable => $composableBuilder(
    column: $table.isNegotiable,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get images =>
      $composableBuilder(column: $table.images, builder: (column) => column);
}

class $$ListingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ListingsTable,
          Listing,
          $$ListingsTableFilterComposer,
          $$ListingsTableOrderingComposer,
          $$ListingsTableAnnotationComposer,
          $$ListingsTableCreateCompanionBuilder,
          $$ListingsTableUpdateCompanionBuilder,
          (Listing, BaseReferences<_$AppDatabase, $ListingsTable, Listing>),
          Listing,
          PrefetchHooks Function()
        > {
  $$ListingsTableTableManager(_$AppDatabase db, $ListingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<double> price = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<String> material = const Value.absent(),
                Value<String> color = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<bool> isNegotiable = const Value.absent(),
                Value<List<String>> images = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ListingsCompanion(
                id: id,
                itemName: itemName,
                description: description,
                price: price,
                category: category,
                condition: condition,
                location: location,
                material: material,
                color: color,
                note: note,
                isNegotiable: isNegotiable,
                images: images,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String itemName,
                required String description,
                required double price,
                required String category,
                required String condition,
                required String location,
                required String material,
                required String color,
                Value<String?> note = const Value.absent(),
                Value<bool> isNegotiable = const Value.absent(),
                required List<String> images,
                Value<int> rowid = const Value.absent(),
              }) => ListingsCompanion.insert(
                id: id,
                itemName: itemName,
                description: description,
                price: price,
                category: category,
                condition: condition,
                location: location,
                material: material,
                color: color,
                note: note,
                isNegotiable: isNegotiable,
                images: images,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ListingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ListingsTable,
      Listing,
      $$ListingsTableFilterComposer,
      $$ListingsTableOrderingComposer,
      $$ListingsTableAnnotationComposer,
      $$ListingsTableCreateCompanionBuilder,
      $$ListingsTableUpdateCompanionBuilder,
      (Listing, BaseReferences<_$AppDatabase, $ListingsTable, Listing>),
      Listing,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ListingsTableTableManager get listings =>
      $$ListingsTableTableManager(_db, _db.listings);
}
