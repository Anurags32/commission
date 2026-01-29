# 📊 Commission Management App

<div align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/SQLite-07405E?style=for-the-badge&logo=sqlite&logoColor=white" alt="SQLite" />
  <img src="https://img.shields.io/badge/Riverpod-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Riverpod" />
</div>

<div align="center">
  <h3>A comprehensive Flutter application for managing sales commissions with modern state management, local database storage, and reusable components.</h3>
</div>

---

## 📱 **App Screenshots**

<div align="center">
  <table>
    <tr>
      <td align="center">
        <img src="assets/screenshots/1.jpeg" width="200" alt="Login Screen"/>
        <br><b>🔐 Login Screen</b>
        <br><sub>Modern authentication UI</sub>
      </td>
      <td align="center">
        <img src="assets/screenshots/2.jpeg" width="200" alt="Dashboard"/>
        <br><b>📊 Dashboard</b>
        <br><sub>Overview with metrics</sub>
      </td>
      <td align="center">
        <img src="assets/screenshots/3.jpeg" width="200" alt="Agents Management"/>
        <br><b>👥 Agents Management</b>
        <br><sub>Agent management system</sub>
      </td>
    </tr>
    <tr>
      <td align="center">
        <img src="assets/screenshots/4.jpeg" width="200" alt="Products & Sales"/>
        <br><b>📦 Products & Sales</b>
        <br><sub>Product catalog & sales</sub>
      </td>
      <td align="center">
        <img src="assets/screenshots/5.jpeg" width="200" alt="Commission Tracking"/>
        <br><b>💰 Commission Tracking</b>
        <br><sub>Real-time commission calculation</sub>
      </td>
      <td align="center">
        <img src="https://via.placeholder.com/200x400/4CAF50/FFFFFF?text=More+Features" width="200" alt="More Features"/>
        <br><b>✨ More Features</b>
        <br><sub>And much more...</sub>
      </td>
    </tr>
  </table>
</div>

## 🎥 **App Demo Video**

<div align="center">
  <video width="300" controls>
    <source src="assets/screenshots/video.mp4" type="video/mp4">
    Your browser does not support the video tag.
  </video>
  <br>
  <sub>📹 Complete app walkthrough showing all features</sub>
</div>

## 📱 **Download APK**

<div align="center">
  <a href="assets/screenshots/app-release.apk" download>
    <img src="https://img.shields.io/badge/Download-APK-brightgreen?style=for-the-badge&logo=android&logoColor=white" alt="Download APK"/>
  </a>
  <br>
  <sub>📲 Ready-to-install Android APK file (47.6MB)</sub>
</div>

---

## 🚀 **Latest Implementation - Riverpod & SQLite**

This project has been completely upgraded with professional-grade architecture:

- **🔄 Riverpod State Management**: Reactive, type-safe state management
- **💾 SQLite Database**: Local data persistence with full CRUD operations
- **🧩 Reusable Components**: Modular, maintainable UI component library
- **📱 Modern UI/UX**: Material Design 3 with responsive layouts
- **⚡ Real-time Updates**: Live data synchronization across screens

---

## 📋 **Table of Contents**

1. [Features](#-features)
2. [Architecture](#-architecture)
3. [Installation & Setup](#-installation--setup)
4. [Project Structure](#-project-structure)
5. [State Management](#-state-management-riverpod)
6. [Database Schema](#-database-schema)
7. [Reusable Components](#-reusable-components)
8. [Screens Overview](#-screens-overview)
9. [API Reference](#-api-reference)
10. [Development Guide](#-development-guide)

---

## ✨ **Features**

<div align="center">
  <table>
    <tr>
      <td align="center" width="33%">
        <img src="https://img.icons8.com/fluency/96/000000/user-group-man-man.png" width="64"/>
        <h3>👥 Agent Management</h3>
        <p>Add, view, edit, and delete sales agents with performance tracking</p>
      </td>
      <td align="center" width="33%">
        <img src="https://img.icons8.com/fluency/96/000000/product.png" width="64"/>
        <h3>📦 Product Catalog</h3>
        <p>Manage products with categories, pricing, and commission rates</p>
      </td>
      <td align="center" width="33%">
        <img src="https://img.icons8.com/fluency/96/000000/sales-performance.png" width="64"/>
        <h3>💰 Sales Recording</h3>
        <p>Record sales with automatic commission calculation</p>
      </td>
    </tr>
    <tr>
      <td align="center" width="33%">
        <img src="https://img.icons8.com/fluency/96/000000/analytics.png" width="64"/>
        <h3>📊 Analytics Dashboard</h3>
        <p>Real-time metrics and performance tracking</p>
      </td>
      <td align="center" width="33%">
        <img src="https://img.icons8.com/fluency/96/000000/database.png" width="64"/>
        <h3>💾 Offline Storage</h3>
        <p>Local SQLite database for offline-first experience</p>
      </td>
      <td align="center" width="33%">
        <img src="https://img.icons8.com/fluency/96/000000/refresh.png" width="64"/>
        <h3>⚡ Real-time Updates</h3>
        <p>Live UI synchronization with Riverpod state management</p>
      </td>
    </tr>
  </table>
</div>

### **Core Functionality**
- 👥 **Agent Management**: Add, view, edit, delete sales agents
- 📦 **Product Management**: Manage products with categories and commission rates
- 💰 **Sales Recording**: Record sales with automatic commission calculation
- 📊 **Analytics Dashboard**: Real-time metrics and performance tracking
- 🔍 **Agent Performance**: Individual agent sales history and analytics

### **Technical Features**
- 🔄 **Offline-First**: All data stored locally, works without internet
- ⚡ **Real-time Updates**: UI automatically updates when data changes
- 🎨 **Modern UI**: Material Design 3 with consistent theming
- 📱 **Responsive Design**: Works on phones, tablets, and desktop
- 🔒 **Type Safety**: Full Dart type safety with proper error handling
- 🧪 **Form Validation**: Comprehensive input validation and error messages

---

## 🏗️ **Architecture**

### **Clean Architecture Layers**

```
┌─────────────────────────────────────┐
│           UI Layer (Screens)        │
├─────────────────────────────────────┤
│       State Management (Riverpod)   │
├─────────────────────────────────────┤
│         Data Layer (SQLite)         │
└─────────────────────────────────────┘
```

### **Key Architectural Decisions**
- **Riverpod**: Chosen for type-safe, testable state management
- **SQLite**: Local database for offline-first data persistence
- **Provider Pattern**: Clean separation of concerns
- **Component Library**: Reusable UI components for consistency

---

## 🛠️ **Installation & Setup**

### **Prerequisites**
- Flutter SDK (3.9.2 or higher)
- Dart SDK (included with Flutter)
- Android Studio / VS Code
- Git

### **Quick Start**

```bash
# Clone the repository
git clone <repository-url>
cd commission_management

# Install dependencies
flutter pub get

# Run the app
flutter run

# Build for production
flutter build apk --release
```

### **Dependencies**

```yaml
dependencies:
  flutter_riverpod: ^2.5.1    # State management
  sqflite: ^2.3.3+1           # Local database
  path: ^1.9.0                # File path utilities
  uuid: ^4.4.0                # Unique ID generation
```

---

## 📁 **Project Structure**

```
lib/
├── main.dart                           # App entry point with ProviderScope
├── models/                             # Data models
│   ├── agent.dart                      # Agent model with serialization
│   ├── product.dart                    # Product model with serialization
│   └── sale.dart                       # Sale model with serialization
├── providers/                          # Riverpod providers
│   ├── database_provider.dart          # Database service provider
│   ├── agents_provider.dart            # Agent state management
│   ├── products_provider.dart          # Product state management
│   └── sales_provider.dart             # Sales state management
├── services/                           # Business logic layer
│   ├── database_service.dart           # SQLite database operations
│   └── data_service.dart               # Legacy service (deprecated)
├── widgets/                            # Reusable UI components
│   └── common/
│       ├── action_button.dart          # Consistent button styling
│       ├── custom_dropdown.dart        # Dropdown form field
│       ├── custom_text_field.dart      # Text input field
│       ├── error_widget.dart           # Error display component
│       ├── loading_widget.dart         # Loading indicator
│       └── stat_card.dart              # Dashboard metric cards
└── screens/                            # Feature screens
    ├── auth/
    │   ├── splash_screen.dart          # App launch screen
    │   └── login_screen.dart           # Authentication screen
    ├── dashboard/
    │   └── dashboard_screen.dart       # Main overview screen
    ├── agents/
    │   ├── agents_list_screen.dart     # Agent listing
    │   ├── agent_detail_screen.dart    # Individual agent view
    │   └── add_agent_screen.dart       # Add new agent form
    ├── products/
    │   ├── products_list_screen.dart   # Product listing
    │   └── add_product_screen.dart     # Add new product form
    └── sales/
        └── record_sale_screen.dart     # Sales recording form
```

---

## 🔄 **State Management (Riverpod)**

### **Provider Architecture**

```dart
// Database Service Provider
final databaseServiceProvider = Provider<DatabaseService>((ref) {
  return DatabaseService();
});

// Agents State Notifier
final agentsProvider = StateNotifierProvider<AgentsNotifier, AsyncValue<List<Agent>>>((ref) {
  final databaseService = ref.watch(databaseServiceProvider);
  return AgentsNotifier(databaseService);
});

// Family Providers for specific lookups
final agentByIdProvider = Provider.family<Agent?, String>((ref, id) {
  final agentsAsync = ref.watch(agentsProvider);
  return agentsAsync.whenOrNull(
    data: (agents) => agents.firstWhere((agent) => agent.id == id),
  );
});
```

### **State Management Benefits**
- **Reactive Updates**: UI automatically rebuilds when data changes
- **Type Safety**: Compile-time error checking
- **Testability**: Easy to unit test providers
- **Performance**: Minimal rebuilds with precise dependencies
- **Developer Experience**: Excellent debugging and DevTools support

### **Usage Example**

```dart
class AgentsListScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final agentsAsync = ref.watch(agentsProvider);
    
    return agentsAsync.when(
      data: (agents) => ListView.builder(
        itemCount: agents.length,
        itemBuilder: (context, index) => AgentCard(agent: agents[index]),
      ),
      loading: () => LoadingWidget(),
      error: (error, stack) => ErrorWidget(error: error),
    );
  }
}
```

---

## 💾 **Database Schema**

### **SQLite Tables**

#### **Agents Table**
```sql
CREATE TABLE agents(
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  level TEXT NOT NULL,
  email TEXT NOT NULL
);
```

#### **Products Table**
```sql
CREATE TABLE products(
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  basePrice REAL NOT NULL,
  commissionRate REAL NOT NULL
);
```

#### **Sales Table**
```sql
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
);
```

### **Database Operations**

```dart
// CRUD Operations Example
class DatabaseService {
  // Create
  Future<void> insertAgent(Agent agent) async {
    final db = await database;
    await db.insert('agents', agent.toMap());
  }
  
  // Read
  Future<List<Agent>> getAllAgents() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('agents');
    return List.generate(maps.length, (i) => Agent.fromMap(maps[i]));
  }
  
  // Update
  Future<void> updateAgent(Agent agent) async {
    final db = await database;
    await db.update('agents', agent.toMap(), where: 'id = ?', whereArgs: [agent.id]);
  }
  
  // Delete
  Future<void> deleteAgent(String id) async {
    final db = await database;
    await db.delete('agents', where: 'id = ?', whereArgs: [id]);
  }
}
```

---

## 🧩 **Reusable Components**

### **Component Library**

#### **StatCard** - Dashboard Metrics
```dart
StatCard(
  title: 'Total Agents',
  value: '${agents.length}',
  icon: Icons.people,
  color: Colors.blue,
  onTap: () => Navigator.push(context, AgentsListScreen()),
)
```

#### **CustomTextField** - Form Input
```dart
CustomTextField(
  label: 'Agent Name',
  controller: nameController,
  prefixIcon: Icon(Icons.person),
  validator: (value) => value?.isEmpty == true ? 'Required' : null,
)
```

#### **CustomDropdown** - Selection Input
```dart
CustomDropdown<Agent>(
  label: 'Select Agent',
  items: agents,
  itemLabel: (agent) => agent.name,
  onChanged: (agent) => setState(() => selectedAgent = agent),
)
```

#### **ActionButton** - Consistent Buttons
```dart
ActionButton(
  title: 'Add Agent',
  icon: Icons.add,
  color: Colors.blue,
  onPressed: () => Navigator.push(context, AddAgentScreen()),
)
```

### **Component Benefits**
- **Consistency**: Uniform look and feel across the app
- **Maintainability**: Single source of truth for styling
- **Reusability**: Use same components across different screens
- **Customization**: Flexible props for different use cases

---

## 📱 **Screens Overview**

### **1. Splash Screen**
- Animated app logo with fade and scale effects
- 3-second loading timer
- Smooth transition to login screen

### **2. Login Screen**
- Email and password input fields
- Form validation with error messages
- Demo authentication (accepts any valid credentials)
- Modern UI with gradient background

### **3. Dashboard Screen**
- **Overview Cards**: Total agents, products, sales, revenue
- **Quick Actions**: Navigate to main features
- **Recent Sales**: Latest transactions preview
- **Pull-to-Refresh**: Update data manually

### **4. Agents Management**

#### **Agents List Screen**
- List of all agents with performance metrics
- Search and filter functionality
- Add new agent floating action button
- Pull-to-refresh support

#### **Agent Detail Screen**
- Complete agent information
- Performance statistics (total sales, commission)
- Sales history with product details
- Edit and delete options

#### **Add Agent Screen**
- Form to create new agents
- Input validation and error handling
- Level selection dropdown
- Success feedback

### **5. Products Management**

#### **Products List Screen**
- Grid/List view of all products
- Category-based organization
- Commission rate display
- Add/Edit/Delete operations

#### **Add Product Screen**
- Product creation form
- Category selection
- Price and commission rate inputs
- Form validation

### **6. Sales Recording**
- Agent and product selection dropdowns
- Quantity and price inputs
- **Real-time commission calculation**
- Formula display: `quantity × price × rate%`
- Form validation and success feedback

---

## 📚 **API Reference**

### **Providers**

#### **AgentsProvider**
```dart
// Watch all agents
final agentsAsync = ref.watch(agentsProvider);

// Add new agent
await ref.read(agentsProvider.notifier).addAgent(
  name: 'John Doe',
  level: 'Senior',
  email: 'john@example.com',
);

// Update agent
await ref.read(agentsProvider.notifier).updateAgent(updatedAgent);

// Delete agent
await ref.read(agentsProvider.notifier).deleteAgent(agentId);
```

#### **ProductsProvider**
```dart
// Watch all products
final productsAsync = ref.watch(productsProvider);

// Get product by ID
final product = ref.watch(productByIdProvider(productId));

// Add new product
await ref.read(productsProvider.notifier).addProduct(
  name: 'iPhone 15',
  category: 'Electronics',
  basePrice: 999.0,
  commissionRate: 5.0,
);
```

#### **SalesProvider**
```dart
// Watch all sales
final salesAsync = ref.watch(salesProvider);

// Get sales by agent
final agentSales = ref.watch(salesByAgentProvider(agentId));

// Record new sale
await ref.read(salesProvider.notifier).addSale(
  agentId: 'agent-id',
  productId: 'product-id',
  quantity: 2,
  unitPrice: 999.0,
  commission: 99.9,
);

// Calculate commission
final commission = ref.read(salesProvider.notifier).calculateCommission(
  quantity: 2,
  unitPrice: 999.0,
  commissionRate: 5.0,
);
```

### **Analytics Providers**
```dart
// Overall analytics
final analytics = ref.watch(analyticsProvider);
// Returns: { 'totalSales': 5000.0, 'totalCommission': 250.0, 'totalTransactions': 10.0 }

// Agent-specific analytics
final agentAnalytics = ref.watch(agentAnalyticsProvider(agentId));
// Returns agent-specific metrics
```

---

## 🛠️ **Development Guide**

### **Adding New Features**

#### **1. Create a New Model**
```dart
class NewModel {
  final String id;
  final String name;
  
  NewModel({required this.id, required this.name});
  
  Map<String, dynamic> toMap() => {'id': id, 'name': name};
  factory NewModel.fromMap(Map<String, dynamic> map) => NewModel(id: map['id'], name: map['name']);
}
```

#### **2. Update Database Schema**
```dart
// Add table creation in DatabaseService._onCreate
await db.execute('''
  CREATE TABLE new_models(
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL
  )
''');
```

#### **3. Create Provider**
```dart
class NewModelsNotifier extends StateNotifier<AsyncValue<List<NewModel>>> {
  NewModelsNotifier(this._databaseService) : super(const AsyncValue.loading()) {
    loadNewModels();
  }
  
  final DatabaseService _databaseService;
  
  Future<void> loadNewModels() async {
    // Implementation
  }
}

final newModelsProvider = StateNotifierProvider<NewModelsNotifier, AsyncValue<List<NewModel>>>((ref) {
  final databaseService = ref.watch(databaseServiceProvider);
  return NewModelsNotifier(databaseService);
});
```

#### **4. Create UI Screen**
```dart
class NewModelsScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final newModelsAsync = ref.watch(newModelsProvider);
    
    return Scaffold(
      appBar: AppBar(title: Text('New Models')),
      body: newModelsAsync.when(
        data: (models) => ListView.builder(
          itemCount: models.length,
          itemBuilder: (context, index) => ListTile(title: Text(models[index].name)),
        ),
        loading: () => LoadingWidget(),
        error: (error, stack) => ErrorDisplayWidget(message: error.toString()),
      ),
    );
  }
}
```

### **Testing**

#### **Unit Testing Providers**
```dart
void main() {
  group('AgentsProvider Tests', () {
    test('should load agents successfully', () async {
      final container = ProviderContainer();
      final agentsNotifier = container.read(agentsProvider.notifier);
      
      await agentsNotifier.loadAgents();
      
      final state = container.read(agentsProvider);
      expect(state.hasValue, true);
    });
  });
}
```

#### **Widget Testing**
```dart
void main() {
  testWidgets('AgentsListScreen displays agents', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(home: AgentsListScreen()),
      ),
    );
    
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsWidgets);
  });
}
```

### **Performance Optimization**

#### **Provider Optimization**
- Use `Provider.family` for parameterized providers
- Implement `select` for specific data subscriptions
- Use `AsyncValue` for loading states

#### **Database Optimization**
- Create indexes for frequently queried columns
- Use transactions for bulk operations
- Implement pagination for large datasets

#### **UI Optimization**
- Use `const` constructors where possible
- Implement `ListView.builder` for large lists
- Use `RepaintBoundary` for expensive widgets

---

## 🎯 **Sample Data**

### **Pre-loaded Agents**
```dart
final sampleAgents = [
  Agent(id: '1', name: 'John Smith', level: 'Senior', email: 'john.smith@company.com'),
  Agent(id: '2', name: 'Sarah Johnson', level: 'Junior', email: 'sarah.johnson@company.com'),
  Agent(id: '3', name: 'Mike Wilson', level: 'Senior', email: 'mike.wilson@company.com'),
  Agent(id: '4', name: 'Emily Davis', level: 'Junior', email: 'emily.davis@company.com'),
];
```

### **Pre-loaded Products**
```dart
final sampleProducts = [
  Product(id: '1', name: 'iPhone 15', category: 'Electronics', basePrice: 999.0, commissionRate: 5.0),
  Product(id: '2', name: 'Samsung TV', category: 'Electronics', basePrice: 1299.0, commissionRate: 8.0),
  Product(id: '3', name: 'Nike Shoes', category: 'Clothing', basePrice: 150.0, commissionRate: 12.0),
  Product(id: '4', name: 'Adidas Jacket', category: 'Clothing', basePrice: 89.0, commissionRate: 15.0),
  Product(id: '5', name: 'MacBook Pro', category: 'Electronics', basePrice: 2499.0, commissionRate: 3.0),
];
```

---

## 🔧 **Configuration**

### **App Configuration**
```dart
// main.dart
void main() {
  runApp(const ProviderScope(child: CommissionTrackerApp()));
}

class CommissionTrackerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Commission Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
```

### **Database Configuration**
```dart
// Database path and version
String path = join(await getDatabasesPath(), 'commission_tracker.db');
int version = 1;
```

---

## 🚀 **Deployment**

### **Android APK**
```bash
flutter build apk --release
```

### **iOS IPA**
```bash
flutter build ios --release
```

### **Web Build**
```bash
flutter build web --release
```

---

## 📄 **License**

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🤝 **Contributing**

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

## 📞 **Support**

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation

---

**Built with ❤️ using Flutter, Riverpod, and SQLite**