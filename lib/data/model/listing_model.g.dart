// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListingModelImpl _$$ListingModelImplFromJson(Map<String, dynamic> json) =>
    _$ListingModelImpl(
      id: json['id'] as String?,
      itemName: json['itemName'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String,
      condition: json['condition'] as String,
      location: json['location'] as String,
      material: json['material'] as String,
      color: json['color'] as String,
      note: json['note'] as String?,
      isNegotiable: json['isNegotiable'] as bool? ?? false,
      images: (json['images'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$ListingModelImplToJson(_$ListingModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemName': instance.itemName,
      'description': instance.description,
      'price': instance.price,
      'category': instance.category,
      'condition': instance.condition,
      'location': instance.location,
      'material': instance.material,
      'color': instance.color,
      'note': instance.note,
      'isNegotiable': instance.isNegotiable,
      'images': instance.images,
    };
