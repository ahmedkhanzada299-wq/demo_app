import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_model.freezed.dart';
part 'listing_model.g.dart';

@freezed
class ListingModel with _$ListingModel {
  const factory ListingModel({
    String? id,
    required String itemName,
    required String description,
    required double price,
    required String category,
    required String condition,
    required String location,
    required String material,
    required String color,
    String? note,
    @Default(false) bool isNegotiable,
    required List<String> images,
  }) = _ListingModel;

  factory ListingModel.fromJson(Map<String, dynamic> json) =>
      _$ListingModelFromJson(json);
}
