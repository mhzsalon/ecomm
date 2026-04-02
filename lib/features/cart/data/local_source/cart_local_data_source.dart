import 'package:ecomm/core/error/exceptions.dart';
import 'package:ecomm/core/storage/hive_local_storage.dart';
import 'package:ecomm/features/cart/data/model/cart_model.dart';

abstract class CartLocalDataSource {
  Future<List<CartModel>> fetchCartItems(String userId);
  Future<void> addToCart(CartModel item);
  Future<void> deleteItem(String id);
  Future<void> updateCartItem(CartModel item);
  Future<void> clearCart();
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final HiveLocalStorage storage;

  CartLocalDataSourceImpl(this.storage);

  @override
  Future<List<CartModel>> fetchCartItems(String userId) async {
    try {
      final items = await storage.getAll();
      final cartItems = items
          .map((e) => CartModel.fromJson(e))
          .where((e) => e.userId == userId)
          .toList();

      // newest first
      cartItems.sort((a, b) => b.createdAt.compareTo(a.createdAt));

      return cartItems;
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> addToCart(CartModel item) async {
    try {
      await storage.putByKey(item.id, item.toJson());
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> deleteItem(String id) async {
    try {
      final items = await storage.getAll();
      final updated = items
          .map((e) => CartModel.fromJson(e))
          .where((e) => e.id != id)
          .map((e) => e.toJson())
          .toList();
      await storage.putAll(updated);
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> updateCartItem(CartModel item) async {
    try {
      final items = await storage.getAll();
      final updated = items
          .map((e) => CartModel.fromJson(e))
          .map((e) => e.id == item.id ? item : e)
          .map((e) => e.toJson())
          .toList();
      await storage.putAll(updated);
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> clearCart() async {
    try {
      await storage.clear();
    } catch (e) {
      throw CacheException(e.toString());
    }
  }
}
