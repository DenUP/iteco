import '../../domain/entities/product.dart';
import '../datasources/product_remote_data_source.dart';
import '../models/product_model.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts({required int limit, required int offset});
}

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remote;
  List<ProductModel>? _cache;

  ProductRepositoryImpl(this.remote);

  Future<void> _ensureCache() async {
    if (_cache == null) {
      _cache = await remote.fetchAllProducts();
    }
  }

  /// Эмулируем пагинацию на клиенте
  @override
  Future<List<Product>> getProducts({
    required int limit,
    required int offset,
  }) async {
    await _ensureCache();
    final slice = _cache!.skip(offset).take(limit).toList();
    return slice.map(_mapModelToEntity).toList();
  }

  Product _mapModelToEntity(ProductModel m) {
    return Product(
      id: m.id,
      title: m.title,
      price: m.price,
      description: m.description,
      category: m.category,
      image: m.image,
      rate: m.rating?.rate,
      count: m.rating?.count,
    );
  }
}
