import 'package:flutter/material.dart';
import '../../data/repositories/product_repository_impl.dart'
    show ProductRepository;
import '../../domain/entities/product.dart';

class ProductListViewModel extends ChangeNotifier {
  final ProductRepository repository;

  List<Product> products = [];
  bool isLoading = false;
  bool hasMore = true;
  final int limit = 10;
  int offset = 0;
  String? error;

  ProductListViewModel(this.repository);

  Future<void> loadInitial() async {
    offset = 0;
    products = [];
    hasMore = true;
    await loadMore();
  }

  Future<void> loadMore() async {
    if (isLoading || !hasMore) return;
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final newItems = await repository.getProducts(
        limit: limit,
        offset: offset,
      );
      if (newItems.length < limit) {
        hasMore = false;
      }
      products.addAll(newItems);
      offset += newItems.length;
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    offset = 0;
    products = [];
    hasMore = true;
    await loadMore();
  }
}
