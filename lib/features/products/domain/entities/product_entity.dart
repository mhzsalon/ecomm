import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final int productId;
  final String name;
  final String description;
  final String image;
  final String category;
  final double price;
  final double rating;

  const ProductEntity({
    required this.productId,
    required this.name,
    required this.description,
    required this.image,
    required this.category,
    required this.price,
    required this.rating,
  });

  @override
  List<Object?> get props => [
    productId,
    name,
    image,
    price,
    rating,
    category,
    description,
  ];
}
