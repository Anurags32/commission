import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/product.dart';
import '../services/database_service.dart';
import 'database_provider.dart';

// State notifier for products
class ProductsNotifier extends StateNotifier<AsyncValue<List<Product>>> {
  ProductsNotifier(this._databaseService) : super(const AsyncValue.loading()) {
    loadProducts();
  }

  final DatabaseService _databaseService;
  final _uuid = const Uuid();

  Future<void> loadProducts() async {
    try {
      state = const AsyncValue.loading();
      final products = await _databaseService.getAllProducts();
      state = AsyncValue.data(products);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> addProduct({
    required String name,
    required String category,
    required double basePrice,
    required double commissionRate,
  }) async {
    try {
      final product = Product(
        id: _uuid.v4(),
        name: name,
        category: category,
        basePrice: basePrice,
        commissionRate: commissionRate,
      );

      await _databaseService.insertProduct(product);
      await loadProducts();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateProduct(Product product) async {
    try {
      await _databaseService.updateProduct(product);
      await loadProducts();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> deleteProduct(String id) async {
    try {
      await _databaseService.deleteProduct(id);
      await loadProducts();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Product? getProductById(String id) {
    return state.whenOrNull(
      data: (products) => products.firstWhere(
        (product) => product.id == id,
        orElse: () => throw Exception('Product not found'),
      ),
    );
  }
}

// Provider for products
final productsProvider =
    StateNotifierProvider<ProductsNotifier, AsyncValue<List<Product>>>((ref) {
      final databaseService = ref.watch(databaseServiceProvider);
      return ProductsNotifier(databaseService);
    });

// Provider for a specific product
final productByIdProvider = Provider.family<Product?, String>((ref, id) {
  final productsAsync = ref.watch(productsProvider);
  return productsAsync.whenOrNull(
    data: (products) {
      try {
        return products.firstWhere((product) => product.id == id);
      } catch (e) {
        return null;
      }
    },
  );
});

// Provider for product categories
final productCategoriesProvider = Provider<List<String>>((ref) {
  final productsAsync = ref.watch(productsProvider);
  return productsAsync.whenOrNull(
        data: (products) {
          final categories = products.map((p) => p.category).toSet().toList();
          categories.sort();
          return categories;
        },
      ) ??
      [];
});
