import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/agent.dart';
import '../models/product.dart';
import '../models/sale.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'commission_tracker.db');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    // Create agents table
    await db.execute('''
      CREATE TABLE agents(
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        level TEXT NOT NULL,
        email TEXT NOT NULL
      )
    ''');

    // Create products table
    await db.execute('''
      CREATE TABLE products(
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        category TEXT NOT NULL,
        basePrice REAL NOT NULL,
        commissionRate REAL NOT NULL
      )
    ''');

    // Create sales table
    await db.execute('''
      CREATE TABLE sales(
        id TEXT PRIMARY KEY,
        agentId TEXT NOT NULL,
        productId TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        unitPrice REAL NOT NULL,
        commission REAL NOT NULL,
        date TEXT NOT NULL,
        FOREIGN KEY (agentId) REFERENCES agents (id),
        FOREIGN KEY (productId) REFERENCES products (id)
      )
    ''');

    // Insert sample data
    await _insertSampleData(db);
  }

  Future<void> _insertSampleData(Database db) async {
    // Sample agents
    final agents = [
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

    for (var agent in agents) {
      await db.insert('agents', agent.toMap());
    }

    // Sample products
    final products = [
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

    for (var product in products) {
      await db.insert('products', product.toMap());
    }
  }

  // Agent operations
  Future<List<Agent>> getAllAgents() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('agents');
    return List.generate(maps.length, (i) => Agent.fromMap(maps[i]));
  }

  Future<Agent?> getAgentById(String id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'agents',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Agent.fromMap(maps.first);
    }
    return null;
  }

  Future<void> insertAgent(Agent agent) async {
    final db = await database;
    await db.insert('agents', agent.toMap());
  }

  Future<void> updateAgent(Agent agent) async {
    final db = await database;
    await db.update(
      'agents',
      agent.toMap(),
      where: 'id = ?',
      whereArgs: [agent.id],
    );
  }

  Future<void> deleteAgent(String id) async {
    final db = await database;
    await db.delete('agents', where: 'id = ?', whereArgs: [id]);
  }

  // Product operations
  Future<List<Product>> getAllProducts() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('products');
    return List.generate(maps.length, (i) => Product.fromMap(maps[i]));
  }

  Future<Product?> getProductById(String id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Product.fromMap(maps.first);
    }
    return null;
  }

  Future<void> insertProduct(Product product) async {
    final db = await database;
    await db.insert('products', product.toMap());
  }

  Future<void> updateProduct(Product product) async {
    final db = await database;
    await db.update(
      'products',
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  Future<void> deleteProduct(String id) async {
    final db = await database;
    await db.delete('products', where: 'id = ?', whereArgs: [id]);
  }

  // Sale operations
  Future<List<Sale>> getAllSales() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('sales');
    return List.generate(maps.length, (i) => Sale.fromMap(maps[i]));
  }

  Future<List<Sale>> getSalesByAgentId(String agentId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'sales',
      where: 'agentId = ?',
      whereArgs: [agentId],
    );
    return List.generate(maps.length, (i) => Sale.fromMap(maps[i]));
  }

  Future<void> insertSale(Sale sale) async {
    final db = await database;
    await db.insert('sales', sale.toMap());
  }

  Future<void> updateSale(Sale sale) async {
    final db = await database;
    await db.update(
      'sales',
      sale.toMap(),
      where: 'id = ?',
      whereArgs: [sale.id],
    );
  }

  Future<void> deleteSale(String id) async {
    final db = await database;
    await db.delete('sales', where: 'id = ?', whereArgs: [id]);
  }

  // Analytics
  Future<double> getTotalSalesAmount() async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT SUM(quantity * unitPrice) as total FROM sales',
    );
    return result.first['total'] as double? ?? 0.0;
  }

  Future<double> getTotalCommissionForAgent(String agentId) async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT SUM(commission) as total FROM sales WHERE agentId = ?',
      [agentId],
    );
    return result.first['total'] as double? ?? 0.0;
  }

  Future<double> getTotalSalesAmountForAgent(String agentId) async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT SUM(quantity * unitPrice) as total FROM sales WHERE agentId = ?',
      [agentId],
    );
    return result.first['total'] as double? ?? 0.0;
  }
}
