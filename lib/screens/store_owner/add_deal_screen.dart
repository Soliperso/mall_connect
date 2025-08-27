import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mall_connect/constants/strings.dart';
import 'package:mall_connect/constants/theme.dart';
import 'package:mall_connect/models/deal_model.dart';
import 'package:mall_connect/models/product_model.dart';
import 'package:mall_connect/models/store_model.dart';
import 'package:mall_connect/services/mock_data_service.dart';
import 'package:mall_connect/widgets/custom_app_bar.dart';
import 'package:mall_connect/widgets/custom_button.dart';
import 'package:mall_connect/widgets/custom_input_field.dart';
import 'package:mall_connect/widgets/product_card.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class AddDealScreen extends StatefulWidget {
  const AddDealScreen({super.key});

  @override
  State<AddDealScreen> createState() => _AddDealScreenState();
}

class _AddDealScreenState extends State<AddDealScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _discountController = TextEditingController();
  
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(days: 7));
  
  bool _isHotDeal = false;
  bool _isLoading = false;
  bool _applyToAllProducts = true;
  
  final MockDataService _mockDataService = MockDataService();
  StoreModel? _store;
  List<ProductModel> _storeProducts = [];
  List<ProductModel> _selectedProducts = [];
  
  @override
  void initState() {
    super.initState();
    _loadData();
  }
  
  Future<void> _loadData() async {
    // Use the first store for demo
    _store = _mockDataService.stores.first;
    
    if (_store != null) {
      _storeProducts = _mockDataService.getProductsByStore(_store!.id);
    }
  }
  
  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _discountController.dispose();
    super.dispose();
  }
  
  Future<void> _selectStartDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    
    if (picked != null && picked != _startDate) {
      setState(() {
        _startDate = picked;
        
        // Ensure end date is after start date
        if (_endDate.isBefore(_startDate)) {
          _endDate = _startDate.add(const Duration(days: 1));
        }
      });
    }
  }
  
  Future<void> _selectEndDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _endDate.isAfter(_startDate) ? _endDate : _startDate.add(const Duration(days: 1)),
      firstDate: _startDate.add(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    
    if (picked != null && picked != _endDate) {
      setState(() {
        _endDate = picked;
      });
    }
  }
  
  void _toggleProductSelection(ProductModel product) {
    setState(() {
      if (_selectedProducts.contains(product)) {
        _selectedProducts.remove(product);
      } else {
        _selectedProducts.add(product);
      }
    });
  }
  
  void _saveDeal() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });
      
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      if (_store == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Store information not available'),
          ),
        );
        setState(() {
          _isLoading = false;
        });
        return;
      }
      
      // Determine deal status based on dates
      final now = DateTime.now();
      DealStatus status;
      if (_startDate.isAfter(now)) {
        status = DealStatus.upcoming;
      } else if (_endDate.isBefore(now)) {
        status = DealStatus.expired;
      } else {
        status = DealStatus.active;
      }
      
      // Get product IDs if specific products selected
      List<String>? productIds;
      if (!_applyToAllProducts && _selectedProducts.isNotEmpty) {
        productIds = _selectedProducts.map((p) => p.id).toList();
      }
      
      // Create new deal with mock data
      final newDeal = DealModel(
        id: const Uuid().v4(),
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        storeId: _store!.id,
        storeName: _store!.name,
        storeLogoUrl: _store!.logoUrl,
        discountPercentage: double.parse(_discountController.text),
        productIds: productIds,
        imageUrl: _store!.bannerUrl,
        startDate: _startDate,
        endDate: _endDate,
        status: status,
        isHotDeal: _isHotDeal,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      // Mock adding to database
      setState(() {
        _isLoading = false;
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Deal created successfully'),
          ),
        );
        Navigator.pop(context);
      }
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: AppStrings.createDeal,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Deal Image Section
            _buildImageSection(),
            const SizedBox(height: 24),
            
            // Deal Details
            const Text(
              'Deal Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Title field
            CustomInputField(
              label: AppStrings.dealTitle,
              hint: 'Enter deal title',
              controller: _titleController,
              isRequired: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter deal title';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            // Description field
            CustomInputField(
              label: AppStrings.description,
              hint: 'Enter deal description',
              controller: _descriptionController,
              isRequired: true,
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter deal description';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            // Discount percentage
            CustomInputField(
              label: AppStrings.discountPercentage,
              hint: 'Enter discount percentage',
              controller: _discountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,1}')),
              ],
              isRequired: true,
              prefixIcon: Icons.percent,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter discount percentage';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                final discount = double.parse(value);
                if (discount <= 0 || discount > 100) {
                  return 'Discount must be between 0 and 100';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            
            // Date range
            const Text(
              'Deal Duration',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Start date picker
            InkWell(
              onTap: () => _selectStartDate(context),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            AppStrings.startDate,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('EEEE, MMMM d, yyyy').format(_startDate),
                            style: const TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_drop_down,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // End date picker
            InkWell(
              onTap: () => _selectEndDate(context),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.event,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            AppStrings.endDate,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('EEEE, MMMM d, yyyy').format(_endDate),
                            style: const TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_drop_down,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Deal options
            const Text(
              'Deal Options',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Hot deal toggle
            SwitchListTile(
              title: const Text('Mark as Hot Deal'),
              subtitle: const Text('Featured deals appear in the Hot Deals section'),
              value: _isHotDeal,
              onChanged: (value) {
                setState(() {
                  _isHotDeal = value;
                });
              },
              activeColor: AppColors.primary,
              contentPadding: EdgeInsets.zero,
            ),
            
            // Product selection
            const Divider(),
            const SizedBox(height: 8),
            
            // Apply to all products toggle
            SwitchListTile(
              title: const Text('Apply to all products'),
              subtitle: const Text('Apply this deal to all store products'),
              value: _applyToAllProducts,
              onChanged: (value) {
                setState(() {
                  _applyToAllProducts = value;
                  if (_applyToAllProducts) {
                    _selectedProducts.clear();
                  }
                });
              },
              activeColor: AppColors.primary,
              contentPadding: EdgeInsets.zero,
            ),
            
            // Product selection section
            if (!_applyToAllProducts) ...[
              const SizedBox(height: 16),
              const Text(
                'Select Products',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Choose products to include in this deal',
                style: TextStyle(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              
              if (_storeProducts.isEmpty)
                const Center(
                  child: Text(
                    'No products available',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                    ),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _storeProducts.length,
                  itemBuilder: (context, index) {
                    final product = _storeProducts[index];
                    final isSelected = _selectedProducts.contains(product);
                    
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: product.images.isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: Image.network(
                                  product.images.first,
                                  width: 40,
                                  height: 40,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : const Icon(Icons.image_not_supported_outlined),
                        title: Text(product.name),
                        subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
                        trailing: Checkbox(
                          value: isSelected,
                          onChanged: (value) {
                            _toggleProductSelection(product);
                          },
                          activeColor: AppColors.primary,
                        ),
                        onTap: () {
                          _toggleProductSelection(product);
                        },
                      ),
                    );
                  },
                ),
            ],
            
            const SizedBox(height: 32),
            
            // Save button
            CustomButton(
              text: AppStrings.createDeal,
              onPressed: _saveDeal,
              isLoading: _isLoading,
              isFullWidth: true,
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
  
  Widget _buildImageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Deal Image',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: () {
                // Add image logic
              },
              icon: const Icon(Icons.add),
              label: const Text('Change'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          height: 150,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.divider),
            image: _store?.bannerUrl != null
                ? DecorationImage(
                    image: NetworkImage(_store!.bannerUrl!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: _store?.bannerUrl == null
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_photo_alternate_outlined,
                        size: 48,
                        color: AppColors.textSecondary,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Add deal image',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                )
              : null,
        ),
      ],
    );
  }
}