import '../models/agent.dart';
import '../models/product.dart';
import '../models/sale.dart';

class DataService {
  static final DataService _instance = DataService._internal();
  factory DataService() => _instance;
  DataService._internal();

  // In-memory data lists
  final List<Agent> _agents = [
    Agent(
      id: '1',
      name: 'John Smith',
      level: 'Senior',
      email: 'john.smith@company.com',
    ),
    Agent(
      id: '2',
      name: 'Sarah Johnson',
      level: 'Junior',
      email: 'sarah.johnson@company.com',
    ),
    Agent(
      id: '3',
      name: 'Mike Wilson',
      level: 'Senior',
      email: 'mike.wilson@company.com',
    ),
    Agent(
      id: '4',
      name: 'Emily Davis',
      level: 'Junior',
      email: 'emily.davis@company.com',
    ),
  ];

  final List<Product> _products = [
    Product(
      id: '1',
      name: 'iPhone 15',
      category: 'Electronics',
      basePrice: 999.0,
      commissionRate: 5.0,
    ),
    Product(
      id: '2',
      name: 'Samsung TV',
      category: 'Electronics',
      basePrice: 1299.0,
      commissionRate: 8.0,
    ),
    Product(
      id: '3',
      name: 'Nike Shoes',
      category: 'Clothing',
      basePrice: 150.0,
      commissionRate: 12.0,
    ),
    Product(
      id: '4',
      name: 'Adidas Jacket',
      category: 'Clothing',
      basePrice: 89.0,
      commissionRate: 15.0,
    ),
    Product(
      id: '5',
      name: 'MacBook Pro',
      category: 'Electronics',
      basePrice: 2499.0,
      commissionRate: 3.0,
    ),
  ];

  final List<Sale> _sales = [];

  // Getters
  List<Agent> get agents => List.unmodifiable(_agents);
  List<Product> get products => List.unmodifiable(_products);
  List<Sale> get sales => List.unmodifiable(_sales);

  // Methods
  Agent? getAgentById(String id) {
    try {
      return _agents.firstWhere((agent) => agent.id == id);
    } catch (e) {
      return null;
    }
  }

  Product? getProductById(String id) {
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Sale> getSalesByAgentId(String agentId) {
    return _sales.where((sale) => sale.agentId == agentId).toList();
  }

  double getTotalCommissionForAgent(String agentId) {
    return getSalesByAgentId(
      agentId,
    ).fold(0.0, (total, sale) => total + sale.commission);
  }

  double getTotalSalesAmountForAgent(String agentId) {
    return getSalesByAgentId(
      agentId,
    ).fold(0.0, (total, sale) => total + (sale.quantity * sale.unitPrice));
  }

  double getTotalSalesAmount() {
    return _sales.fold(
      0.0,
      (total, sale) => total + (sale.quantity * sale.unitPrice),
    );
  }

  void addSale(Sale sale) {
    _sales.add(sale);
  }

  double calculateCommission(
    int quantity,
    double unitPrice,
    double commissionRate,
  ) {
    return quantity * unitPrice * (commissionRate / 100);
  }
}
