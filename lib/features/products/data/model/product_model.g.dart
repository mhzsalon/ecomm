// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductModel _$ProductModelFromJson(Map<String, dynamic> json) =>
    _ProductModel(
      productId: (json['id'] as num).toInt(),
      name: json['title'] as String,
      description: json['description'] as String,
      image: json['thumbnail'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
    );

Map<String, dynamic> _$ProductModelToJson(_ProductModel instance) =>
    <String, dynamic>{
      'id': instance.productId,
      'title': instance.name,
      'description': instance.description,
      'thumbnail': instance.image,
      'category': instance.category,
      'price': instance.price,
      'rating': instance.rating,
    };
