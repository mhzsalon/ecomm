import 'package:ecomm/features/cart/data/local_source/cart_local_data_source.dart';
import 'package:ecomm/features/cart/domain/repositories/cart_repository.dart';
import 'package:ecomm/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:ecomm/core/storage/hive_local_storage.dart';
import 'package:ecomm/features/cart/domain/usecase/add_cart_usecase.dart';
import 'package:ecomm/features/cart/domain/usecase/clear_cart_usecase.dart';
import 'package:ecomm/features/cart/domain/usecase/delete_cart_item_usecase.dart';
import 'package:ecomm/features/cart/domain/usecase/fetch_cart_item_usecase.dart';
import 'package:ecomm/features/cart/domain/usecase/update_cart_item_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

// ─── Boxes ───────────────────────────────────────────────
final cartBoxProvider = Provider<Box>((ref) {
  throw UnimplementedError('Cart box not initialized');
});

// ─── Storage ─────────────────────────────────────────────
final cartStorageProvider = Provider<HiveLocalStorage>(
  (ref) => HiveLocalStorage(ref.watch(cartBoxProvider)),
);

// ─── Data Sources ─────────────────────────────────────────
final cartLocalDataSourceProvider = Provider<CartLocalDataSource>(
  (ref) => CartLocalDataSourceImpl(ref.watch(cartStorageProvider)),
);

// ─── Repository ───────────────────────────────────────────
final cartRepositoryProvider = Provider<CartRepository>(
  (ref) => CartRepositoryImpl(
    localDataSource: ref.watch(cartLocalDataSourceProvider),
  ),
);

// ─── Usecases ─────────────────────────────────────────────
final fetchCartUsecaseProvider = Provider<FetchCartItemUsecase>(
  (ref) => FetchCartItemUsecase(ref.watch(cartRepositoryProvider)),
);

final addCartUsecaseProvider = Provider<AddCartUsecase>(
  (ref) => AddCartUsecase( ref.watch(cartRepositoryProvider)),
);

final deleteCartItemUsecaseProvider = Provider<DeleteCartItemUsecase>(
  (ref) => DeleteCartItemUsecase(ref.watch(cartRepositoryProvider)),
);

final updateCartItemUsecaseProvider = Provider<UpdateCartItemUsecase>(
  (ref) =>
      UpdateCartItemUsecase( ref.watch(cartRepositoryProvider)),
);

final clearCartUsecaseProvider = Provider<ClearCartUsecase>(
  (ref) => ClearCartUsecase(ref.watch(cartRepositoryProvider)),
);
