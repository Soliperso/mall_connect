import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mall_connect/constants/strings.dart';
import 'package:mall_connect/constants/theme.dart';
import 'package:mall_connect/models/product_model.dart';
import 'package:mall_connect/models/store_model.dart';
import 'package:mall_connect/services/mock_data_service.dart';
import 'package:mall_connect/widgets/custom_app_bar.dart';
import 'package:mall_connect/widgets/custom_button.dart';
import 'package:mall_connect/widgets/custom_input_field.dart';
import 'package:uuid/uuid.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();
  
  String _selectedCategory = 'Other';
  final List<String> _categories = [
    'Men\'s Clothing',
    'Women\'s Clothing',
    'Accessories',
    'Footwear',
    'Electronics',
    'Home & Decor',
    'Sports',
    'Books',
    'Other',
  ];
  
  bool _isAvailable = true;
  bool _isLoading = false;
  
  final MockDataService _mockDataService = MockDataService();
  StoreModel? _store;
  
  @override
  void initState() {
    super.initState();
    // For demo, use the first store
    _store = _mockDataService.stores.first;
  }
  
  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
    super.dispose();
  }
  
  void _saveProduct() async {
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
      
      // Create new product with mock data
      final newProduct = ProductModel(
        id: const Uuid().v4(),
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim(),
        price: double.parse(_priceController.text),
        category: _selectedCategory,
        quantity: int.parse(_quantityController.text),
        storeId: _store!.id,
        images: [
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e',
        ],
        isAvailable: _isAvailable,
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
            content: Text('Product added successfully'),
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
        title: AppStrings.addProduct,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Product Image Section
            _buildImageSection(),
            const SizedBox(height: 24),
            
            // Product Details
            const Text(
              'Product Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Name field
            CustomInputField(
              label: AppStrings.productName,
              hint: 'Enter product name',
              controller: _nameController,
              isRequired: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter product name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            // Description field
            CustomInputField(
              label: AppStrings.description,
              hint: 'Enter product description',
              controller: _descriptionController,
              isRequired: true,
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter product description';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            // Category dropdown
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  AppStrings.category,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedCategory,
                      isExpanded: true,
                      hint: const Text('Select category'),
                      items: _categories.map((category) {
                        return DropdownMenuItem<String>(
                          value: category,
                          child: Text(category),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            _selectedCategory = value;
                          });
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Price field
            CustomInputField(
              label: AppStrings.price,
              hint: 'Enter price',
              controller: _priceController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
              ],
              isRequired: true,
              prefixIcon: Icons.attach_money,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter price';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid price';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            // Quantity field
            CustomInputField(
              label: AppStrings.quantity,
              hint: 'Enter quantity',
              controller: _quantityController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              isRequired: true,
              prefixIcon: Icons.inventory_2_outlined,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter quantity';
                }
                if (int.tryParse(value) == null) {
                  return 'Please enter a valid quantity';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            // Availability toggle
            Row(
              children: [
                const Text(
                  'Available for sale',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Switch(
                  value: _isAvailable,
                  onChanged: (value) {
                    setState(() {
                      _isAvailable = value;
                    });
                  },
                  activeColor: AppColors.primary,
                ),
              ],
            ),
            const SizedBox(height: 32),
            
            // Save button
            CustomButton(
              text: AppStrings.save,
              onPressed: _saveProduct,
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
              'Product Images',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              ' *',
              style: TextStyle(
                color: AppColors.error,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: () {
                // Add image logic
              },
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            // Placeholder image
            _buildImagePlaceholder(true),
            const SizedBox(width: 16),
            _buildImagePlaceholder(false),
            const SizedBox(width: 16),
            _buildImagePlaceholder(false),
          ],
        ),
      ],
    );
  }
  
  Widget _buildImagePlaceholder(bool isMain) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isMain ? AppColors.primary : AppColors.divider,
          width: isMain ? 2 : 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.add_photo_alternate_outlined,
            color: AppColors.textSecondary,
          ),
          if (isMain) ...[
            const SizedBox(height: 4),
            const Text(
              'Main',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.primary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}