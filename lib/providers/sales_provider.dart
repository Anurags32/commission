import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/sale.dart';
import '../services/database_service.dart';
import 'database_provider.dart';

// State notifier for sales
class SalesNotifier extends StateNotifier<AsyncValue<List<Sale>>> {
  SalesNotifier(this._databaseService) : super(const AsyncValue.loading()) {
    loadSales();
  }

  final DatabaseService _databaseService;
  final _uuid = const Uuid();

  Future<void> loadSales() async {
    try {
      state = const AsyncValue.loading();
      final sales = await _databaseService.getAllSales();
      state = AsyncValue.data(sales);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> addSale({
    required String agentId,
    required String productId,
    required int quantity,
    required double unitPrice,
    required double commission,
  }) async {
    try {
      final sale = Sale(
        id: _uuid.v4(),
        agentId: agentId,
        productId: productId,
        quantity: quantity,
        unitPrice: unitPrice,
        commission: commission,
        date: DateTime.now(),
      );

      await _databaseService.insertSale(sale);
      await loadSales();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateSale(Sale sale) async {
    try {
      await _databaseService.updateSale(sale);
      await loadSales();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> deleteSale(String id) async {
    try {
      await _databaseService.deleteSale(id);
      await loadSales();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  double calculateCommission(
    int quantity,
    double unitPrice,
    double commissionRate,
  ) {
    return quantity * unitPrice * (commissionRate / 100);
  }
}

// Provider for sales
final salesProvider =
    StateNotifierProvider<SalesNotifier, AsyncValue<List<Sale>>>((ref) {
      final databaseService = ref.watch(databaseServiceProvider);
      return SalesNotifier(databaseService);
    });

// Provider for sales by agent
final salesByAgentProvider = Provider.family<List<Sale>, String>((
  ref,
  agentId,
) {
  final salesAsync = ref.watch(salesProvider);
  return salesAsync.whenOrNull(
        data: (sales) =>
            sales.where((sale) => sale.agentId == agentId).toList(),
      ) ??
      [];
});

// Provider for analytics
final analyticsProvider = Provider<Map<String, double>>((ref) {
  final salesAsync = ref.watch(salesProvider);
  return salesAsync.whenOrNull(
        data: (sales) {
          double totalSales = 0;
          double totalCommission = 0;

          for (var sale in sales) {
            totalSales += sale.quantity * sale.unitPrice;
            totalCommission += sale.commission;
          }

          return {
            'totalSales': totalSales,
            'totalCommission': totalCommission,
            'totalTransactions': sales.length.toDouble(),
          };
        },
      ) ??
      {'totalSales': 0, 'totalCommission': 0, 'totalTransactions': 0};
});

// Provider for agent analytics
final agentAnalyticsProvider = Provider.family<Map<String, double>, String>((
  ref,
  agentId,
) {
  final agentSales = ref.watch(salesByAgentProvider(agentId));

  double totalSales = 0;
  double totalCommission = 0;

  for (var sale in agentSales) {
    totalSales += sale.quantity * sale.unitPrice;
    totalCommission += sale.commission;
  }

  return {
    'totalSales': totalSales,
    'totalCommission': totalCommission,
    'totalTransactions': agentSales.length.toDouble(),
  };
});
