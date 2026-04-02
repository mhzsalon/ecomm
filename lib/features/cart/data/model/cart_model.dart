import 'package:ecomm/features/cart/domain/entities/cart_entity.dart';
import 'package:ecomm/features/products/data/model/product_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_model.freezed.dart';
part 'cart_model.g.dart';

@freezed
abstract class CartModel with _$CartModel {
  const CartModel._();

  const factory CartModel({
    required String id,
    required String userId,
    required ProductModel product,
    required int quantity,
    required double totalPrice,
    required DateTime createdAt,
  }) = _CartModel;

  factory CartModel.fromJson(Map<String, dynamic> json) =>
      _$CartModelFromJson(json);

  factory CartModel.fromEntity(CartEntity entity) => CartModel(
    id: entity.id,
    userId: entity.userId,
    product: ProductModel.fromEntity(entity.product),
    quantity: entity.quantity,
    totalPrice: entity.totalPrice,
    createdAt: entity.createdAt,
  );

  CartEntity toEntity() => CartEntity(
    id: id,
    userId: userId,
    product: product.toEntity(),
    quantity: quantity,
    totalPrice: totalPrice,
    createdAt: createdAt,
  );
}
