import 'package:ecomm/features/products/domain/entities/product_entity.dart';
import 'package:equatable/equatable.dart';

class CartEntity extends Equatable {
  final String id;
  final String userId;
  final ProductEntity product;
  final int quantity;
  final double totalPrice;
  final DateTime createdAt;

  const CartEntity({
    required this.id,
    required this.userId,
    required this.product,
    required this.quantity,
    required this.totalPrice,
    required this.createdAt,
  });

  CartEntity copyWith({
    String? id,
    String? userId,
    ProductEntity? product,
    int? quantity,
    double? totalPrice,
    DateTime? createdAt,
  }) {
    return CartEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      totalPrice: totalPrice ?? this.totalPrice,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    product,
    quantity,
    totalPrice,
    createdAt,
  ];
}
