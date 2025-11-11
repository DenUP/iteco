import 'package:dio/dio.dart';
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final Dio dio;
  ProductRemoteDataSource(this.dio);

  Future<List<ProductModel>> fetchAllProducts() async {
    final response = await dio.get('/products');
    final List data = response.data as List;
    return data.map((e) => ProductModel.fromJson(e)).toList();
  }
}
