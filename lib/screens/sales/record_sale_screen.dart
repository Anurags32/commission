import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/agents_provider.dart';
import '../../providers/products_provider.dart';
import '../../providers/sales_provider.dart';
import '../../models/agent.dart';
import '../../models/product.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/common/error_widget.dart';
import '../../widgets/common/custom_text_field.dart';
import '../../widgets/common/custom_dropdown.dart';

class RecordSaleScreen extends ConsumerStatefulWidget {
  const RecordSaleScreen({super.key});

  @override
  ConsumerState<RecordSaleScreen> createState() => _RecordSaleScreenState();
}

class _RecordSaleScreenState extends ConsumerState<RecordSaleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _quantityController = TextEditingController();
  final _unitPriceController = TextEditingController();

  Agent? _selectedAgent;
  Product? _selectedProduct;
  double _calculatedCommission = 0.0;
  bool _isLoading = false;

  @override
  void dispose() {
    _quantityController.dispose();
    _unitPriceController.dispose();
    super.dispose();
  }

  void _calculateCommission() {
    if (_selectedProduct != null &&
        _quantityController.text.isNotEmpty &&
        _unitPriceController.text.isNotEmpty) {
      final quantity = int.tryParse(_quantityController.text) ?? 0;
      final unitPrice = double.tryParse(_unitPriceController.text) ?? 0.0;

      if (quantity > 0 && unitPrice > 0) {
        setState(() {
          _calculatedCommission = ref
              .read(salesProvider.notifier)
              .calculateCommission(
                quantity,
                unitPrice,
                _selectedProduct!.commissionRate,
              );
        });
      } else {
        setState(() {
          _calculatedCommission = 0.0;
        });
      }
    } else {
      setState(() {
        _calculatedCommission = 0.0;
      });
    }
  }

  void _onProductChanged(Product? product) {
    setState(() {
      _selectedProduct = product;
      if (product != null) {
        _unitPriceController.text = product.basePrice.toStringAsFixed(2);
      } else {
        _unitPriceController.clear();
      }
    });
    _calculateCommission();
  }

  Future<void> _saveSale() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedAgent == null || _selectedProduct == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select both agent and product'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final quantity = int.parse(_quantityController.text);
      final unitPrice = double.parse(_unitPriceController.text);

      await ref
          .read(salesProvider.notifier)
          .addSale(
            agentId: _selectedAgent!.id,
            productId: _selectedProduct!.id,
            quantity: quantity,
            unitPrice: unitPrice,
            commission: _calculatedCommission,
          );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Sale recorded successfully! Commission: \$${_calculatedCommission.toStringAsFixed(2)}',
            ),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 3),
          ),
        );

        // Clear form
        setState(() {
          _selectedAgent = null;
          _selectedProduct = null;
          _quantityController.clear();
          _unitPriceController.clear();
          _calculatedCommission = 0.0;
        });
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error recording sale: $error'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final agentsAsync = ref.watch(agentsProvider);
    final productsAsync = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Record Sale'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: agentsAsync.when(
        data: (agents) => productsAsync.when(
          data: (products) {
            if (agents.isEmpty || products.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.warning_outlined,
                      size: 64,
                      color: Colors.orange.shade400,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Cannot record sales',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      agents.isEmpty
                          ? 'Please add agents first'
                          : 'Please add products first',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              );
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // Agent Selection
                    CustomDropdown<Agent>(
                      label: 'Select Agent',
                      value: _selectedAgent,
                      items: agents,
                      itemLabel: (agent) => '${agent.name} (${agent.level})',
                      prefixIcon: const Icon(Icons.person),
                      onChanged: (agent) {
                        setState(() {
                          _selectedAgent = agent;
                        });
                      },
                      validator: (value) {
                        if (value == null) {
                          return 'Please select an agent';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    // Product Selection
                    CustomDropdown<Product>(
                      label: 'Select Product',
                      value: _selectedProduct,
                      items: products,
                      itemLabel: (product) =>
                          '${product.name} - \$${product.basePrice.toStringAsFixed(2)} (${product.commissionRate}%)',
                      prefixIcon: const Icon(Icons.inventory),
                      onChanged: _onProductChanged,
                      validator: (value) {
                        if (value == null) {
                          return 'Please select a product';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    // Quantity Input
                    CustomTextField(
                      label: 'Quantity',
                      hint: 'Enter quantity',
                      controller: _quantityController,
                      keyboardType: TextInputType.number,
                      prefixIcon: const Icon(Icons.numbers),
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (value) => _calculateCommission(),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter quantity';
                        }
                        final quantity = int.tryParse(value);
                        if (quantity == null || quantity <= 0) {
                          return 'Please enter a valid quantity';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    // Unit Price Input
                    CustomTextField(
                      label: 'Unit Price',
                      hint: 'Enter unit price',
                      controller: _unitPriceController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      prefixIcon: const Icon(Icons.attach_money),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d+\.?\d{0,2}'),
                        ),
                      ],
                      onChanged: (value) => _calculateCommission(),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter unit price';
                        }
                        final price = double.tryParse(value);
                        if (price == null || price <= 0) {
                          return 'Please enter a valid price';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 32),

                    // Commission Calculation Display
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.green.shade50, Colors.green.shade100],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.green.shade200),
                      ),
                      child: Column(
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.calculate, color: Colors.green),
                              SizedBox(width: 8),
                              Text(
                                'Calculated Commission',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '\$${_calculatedCommission.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          if (_selectedProduct != null &&
                              _quantityController.text.isNotEmpty &&
                              _unitPriceController.text.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              'Formula: ${_quantityController.text} × \$${_unitPriceController.text} × ${_selectedProduct!.commissionRate}%',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.green.shade700,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Save Button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _saveSale,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                        ),
                        child: _isLoading
                            ? const CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              )
                            : const Text(
                                'Save Sale',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          loading: () => const LoadingWidget(message: 'Loading products...'),
          error: (error, stack) => ErrorDisplayWidget(
            message: error.toString(),
            onRetry: () => ref.invalidate(productsProvider),
          ),
        ),
        loading: () => const LoadingWidget(message: 'Loading agents...'),
        error: (error, stack) => ErrorDisplayWidget(
          message: error.toString(),
          onRetry: () => ref.invalidate(agentsProvider),
        ),
      ),
    );
  }
}
