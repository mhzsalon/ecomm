import 'package:ecomm/features/products/domain/entities/product_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
abstract class ProductModel with _$ProductModel {
  const ProductModel._();

  const factory ProductModel({
    @JsonKey(name: "id") required int productId,
    @JsonKey(name: "title") required String name,
    required String description,
    @JsonKey(name: "thumbnail") required String image,
    required String category,
    required double price,
    required double rating,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  factory ProductModel.fromEntity(ProductEntity entity) => ProductModel(
    productId: entity.productId,
    name: entity.name,
    description: entity.description,
    image: entity.image,
    category: entity.category,
    price: entity.price,
    rating: entity.rating,
  );

  ProductEntity toEntity() => ProductEntity(
    productId: productId,
    name: name,
    description: description,
    image: image,
    category: category,
    price: price,
    rating: rating,
  );
}
