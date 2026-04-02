import 'dart:convert';

import 'package:ecomm/core/error/exceptions.dart';
import 'package:ecomm/features/products/data/model/product_model.dart';
import 'package:http/http.dart' as http;

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> fetchProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final http.Client client;

  ProductRemoteDataSourceImpl(this.client);

  static const _baseUrl = 'https://dummyjson.com/products';
  // 'https://fake-store-api.mock.beeceptor.com/api/products';

  @override
  Future<List<ProductModel>> fetchProducts() async {
    try {
      final url = Uri.parse(_baseUrl);
      final response = await client.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body)["products"];
        return data.map((e) => ProductModel.fromJson(e)).toList();
      } else {
        throw ServerException(
          'Failed to fetch products: ${response.statusCode}',
        );
      }
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
