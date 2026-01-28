import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/agents_provider.dart';
import '../../providers/products_provider.dart';
import '../../providers/sales_provider.dart';
import '../../widgets/common/stat_card.dart';
import '../../widgets/common/action_button.dart';
import '../agents/agents_list_screen.dart';
import '../products/products_list_screen.dart';
import '../sales/record_sale_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final agentsAsync = ref.watch(agentsProvider);
    final productsAsync = ref.watch(productsProvider);
    final salesAsync = ref.watch(salesProvider);
    final analytics = ref.watch(analyticsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Commission Tracker'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(agentsProvider);
          ref.invalidate(productsProvider);
          ref.invalidate(salesProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             
              const Text(
                'Overview',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.5,
                children: [
                  agentsAsync.when(
                    data: (agents) => StatCard(
                      title: 'Total Agents',
                      value: '${agents.length}',
                      icon: Icons.people,
                      color: Colors.blue,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AgentsListScreen(),
                        ),
                      ),
                    ),
                    loading: () => const StatCard(
                      title: 'Total Agents',
                      value: '...',
                      icon: Icons.people,
                      color: Colors.blue,
                    ),
                    error: (_, __) => const StatCard(
                      title: 'Total Agents',
                      value: 'Error',
                      icon: Icons.people,
                      color: Colors.red,
                    ),
                  ),
                  productsAsync.when(
                    data: (products) => StatCard(
                      title: 'Total Products',
                      value: '${products.length}',
                      icon: Icons.inventory,
                      color: Colors.green,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProductsListScreen(),
                        ),
                      ),
                    ),
                    loading: () => const StatCard(
                      title: 'Total Products',
                      value: '...',
                      icon: Icons.inventory,
                      color: Colors.green,
                    ),
                    error: (_, __) => const StatCard(
                      title: 'Total Products',
                      value: 'Error',
                      icon: Icons.inventory,
                      color: Colors.red,
                    ),
                  ),
                  StatCard(
                    title: 'Total Sales',
                    value: '${analytics['totalTransactions']?.toInt() ?? 0}',
                    icon: Icons.trending_up,
                    color: Colors.orange,
                  ),
                  StatCard(
                    title: 'Sales Amount',
                    value:
                        '\$${analytics['totalSales']?.toStringAsFixed(2) ?? '0.00'}',
                    icon: Icons.attach_money,
                    color: Colors.purple,
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text(
                'Quick Actions',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  ActionButton(
                    title: 'View Agents',
                    icon: Icons.people,
                    color: Colors.blue,
                    isExpanded: true,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AgentsListScreen(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  ActionButton(
                    title: 'View Products',
                    icon: Icons.inventory,
                    color: Colors.green,
                    isExpanded: true,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProductsListScreen(),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: ActionButton(
                  title: 'Record Sale',
                  icon: Icons.add_shopping_cart,
                  color: Colors.orange,
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RecordSaleScreen(),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

            
              salesAsync.when(
                data: (sales) {
                  if (sales.isEmpty) return const SizedBox.shrink();

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Recent Sales',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Card(
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: (sales.length > 5) ? 5 : sales.length,
                          itemBuilder: (context, index) {
                            final sale = sales[index];
                            final agent = ref.watch(
                              agentByIdProvider(sale.agentId),
                            );
                            final product = ref.watch(
                              productByIdProvider(sale.productId),
                            );

                            return ListTile(
                              leading: CircleAvatar(
                                backgroundColor: Colors.orange.shade100,
                                child: Icon(
                                  Icons.shopping_cart,
                                  color: Colors.orange,
                                ),
                              ),
                              title: Text(product?.name ?? 'Unknown Product'),
                              subtitle: Text(
                                '${agent?.name ?? 'Unknown Agent'} • Qty: ${sale.quantity}',
                              ),
                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    '\$${(sale.quantity * sale.unitPrice).toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Commission: \$${sale.commission.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.green.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
                loading: () => const SizedBox.shrink(),
                error: (_, __) => const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
