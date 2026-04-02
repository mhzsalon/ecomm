import 'package:ecomm/features/products/data/remote_source/product_remote_data_source.dart';
import 'package:ecomm/features/products/data/repositories/product_repository_impl.dart';
import 'package:ecomm/features/products/domain/repositories/product_repository.dart';
import 'package:ecomm/features/products/domain/usecase/fetch_product_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

// ─── Http Client ──────────────────────────────────────────
final httpClientProvider = Provider<http.Client>((ref) {
  final client = http.Client();
  ref.onDispose(client.close); // prevent memory leaks
  return client;
});

// ─── Data Sources ─────────────────────────────────────────
final providerOfProductRemoteDataSource = Provider<ProductRemoteDataSource>(
  (ref) => ProductRemoteDataSourceImpl(ref.watch(httpClientProvider)),
);

// ─── Repository ───────────────────────────────────────────
final providerOfProductRepository = Provider<ProductRepository>(
  (ref) => ProductRepositoryImpl(ref.watch(providerOfProductRemoteDataSource)),
);

// ─── Usecases ─────────────────────────────────────────────
final providerOfFetchProductsUsecase = Provider<FetchProductUsecase>(
  (ref) => FetchProductUsecase(ref.watch(providerOfProductRepository)),
);
