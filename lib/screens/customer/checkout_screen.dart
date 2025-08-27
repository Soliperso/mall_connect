import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mall_connect/constants/routes.dart';
import 'package:mall_connect/constants/theme.dart';
import 'package:mall_connect/providers/cart_provider.dart';
import 'package:mall_connect/providers/user_provider.dart';
import 'package:mall_connect/widgets/custom_app_bar.dart';
import 'package:mall_connect/widgets/custom_button.dart';
import 'package:mall_connect/widgets/custom_input_field.dart';
import 'package:mall_connect/widgets/loading_widget.dart';

enum CheckoutStep {
  deliveryAddress,
  paymentMethod,
  orderSummary,
  orderConfirmation,
}

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  CheckoutStep _currentStep = CheckoutStep.deliveryAddress;
  final _addressFormKey = GlobalKey<FormState>();
  final _paymentFormKey = GlobalKey<FormState>();
  
  // Address form controllers
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressLine1Controller = TextEditingController();
  final _addressLine2Controller = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _zipCodeController = TextEditingController();
  
  // Payment form controllers
  final _cardNumberController = TextEditingController();
  final _cardHolderController = TextEditingController();
  final _expiryDateController = TextEditingController();
  final _cvvController = TextEditingController();
  
  // Selected values
  String _selectedPaymentMethod = 'Credit Card';
  bool _saveAddress = false;
  bool _savePayment = false;
  bool _isPlacingOrder = false;

  @override
  void initState() {
    super.initState();
    
    // Pre-fill address form with user details if available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      if (userProvider.currentUser != null) {
        _nameController.text = userProvider.currentUser!.name;
        // You would also pre-fill other fields if they were part of the user profile
      }
    });
  }

  @override
  void dispose() {
    // Dispose address form controllers
    _nameController.dispose();
    _phoneController.dispose();
    _addressLine1Controller.dispose();
    _addressLine2Controller.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipCodeController.dispose();
    
    // Dispose payment form controllers
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _expiryDateController.dispose();
    _cvvController.dispose();
    
    super.dispose();
  }

  void _nextStep() {
    switch (_currentStep) {
      case CheckoutStep.deliveryAddress:
        if (_addressFormKey.currentState!.validate()) {
          setState(() {
            _currentStep = CheckoutStep.paymentMethod;
          });
        }
        break;
      case CheckoutStep.paymentMethod:
        if (_paymentFormKey.currentState!.validate()) {
          setState(() {
            _currentStep = CheckoutStep.orderSummary;
          });
        }
        break;
      case CheckoutStep.orderSummary:
        _placeOrder();
        break;
      case CheckoutStep.orderConfirmation:
        // Already at the final step
        break;
    }
  }

  void _previousStep() {
    switch (_currentStep) {
      case CheckoutStep.deliveryAddress:
        // Already at the first step, go back to cart
        Navigator.pop(context);
        break;
      case CheckoutStep.paymentMethod:
        setState(() {
          _currentStep = CheckoutStep.deliveryAddress;
        });
        break;
      case CheckoutStep.orderSummary:
        setState(() {
          _currentStep = CheckoutStep.paymentMethod;
        });
        break;
      case CheckoutStep.orderConfirmation:
        // Cannot go back from confirmation
        break;
    }
  }

  Future<void> _placeOrder() async {
    setState(() {
      _isPlacingOrder = true;
    });
    
    // Simulate order processing
    await Future.delayed(const Duration(seconds: 2));
    
    // Get cart provider
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    
    // Clear cart after order is placed
    await cartProvider.clearCart();
    
    // Move to confirmation step
    setState(() {
      _isPlacingOrder = false;
      _currentStep = CheckoutStep.orderConfirmation;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Checkout',
        showBackButton: _currentStep != CheckoutStep.orderConfirmation,
        leading: _currentStep != CheckoutStep.orderConfirmation
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _previousStep,
              )
            : null,
      ),
      body: _buildCurrentStep(),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case CheckoutStep.deliveryAddress:
        return _buildDeliveryAddressStep();
      case CheckoutStep.paymentMethod:
        return _buildPaymentMethodStep();
      case CheckoutStep.orderSummary:
        return _buildOrderSummaryStep();
      case CheckoutStep.orderConfirmation:
        return _buildOrderConfirmationStep();
    }
  }

  Widget _buildStepIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          _buildStepCircle(1, _currentStep.index >= 0),
          _buildStepLine(_currentStep.index >= 1),
          _buildStepCircle(2, _currentStep.index >= 1),
          _buildStepLine(_currentStep.index >= 2),
          _buildStepCircle(3, _currentStep.index >= 2),
        ],
      ),
    );
  }

  Widget _buildStepCircle(int step, bool isActive) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? AppColors.primary : Colors.grey.shade300,
      ),
      child: Center(
        child: Text(
          '$step',
          style: TextStyle(
            color: isActive ? Colors.white : Colors.grey.shade700,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildStepLine(bool isActive) {
    return Expanded(
      child: Container(
        height: 2,
        color: isActive ? AppColors.primary : Colors.grey.shade300,
      ),
    );
  }

  Widget _buildDeliveryAddressStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStepIndicator(),
          const Text(
            'Delivery Address',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          Form(
            key: _addressFormKey,
            child: Column(
              children: [
                CustomInputField(
                  label: 'Full Name',
                  hint: 'Enter your full name',
                  controller: _nameController,
                  prefixIcon: Icons.person_outline,
                  isRequired: true,
                ),
                const SizedBox(height: 16),
                CustomInputField(
                  label: 'Phone Number',
                  hint: 'Enter your phone number',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  prefixIcon: Icons.phone_outlined,
                  isRequired: true,
                ),
                const SizedBox(height: 16),
                CustomInputField(
                  label: 'Address Line 1',
                  hint: 'Street address, P.O. box',
                  controller: _addressLine1Controller,
                  prefixIcon: Icons.home_outlined,
                  isRequired: true,
                ),
                const SizedBox(height: 16),
                CustomInputField(
                  label: 'Address Line 2 (Optional)',
                  hint: 'Apartment, suite, unit, building, floor, etc.',
                  controller: _addressLine2Controller,
                  prefixIcon: Icons.home_outlined,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: CustomInputField(
                        label: 'City',
                        hint: 'Enter city',
                        controller: _cityController,
                        prefixIcon: Icons.location_city_outlined,
                        isRequired: true,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 1,
                      child: CustomInputField(
                        label: 'State',
                        hint: 'Enter state',
                        controller: _stateController,
                        prefixIcon: Icons.map_outlined,
                        isRequired: true,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                CustomInputField(
                  label: 'ZIP Code',
                  hint: 'Enter ZIP code',
                  controller: _zipCodeController,
                  keyboardType: TextInputType.number,
                  prefixIcon: Icons.pin_outlined,
                  isRequired: true,
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  title: const Text('Save address for future orders'),
                  value: _saveAddress,
                  onChanged: (value) {
                    setState(() {
                      _saveAddress = value;
                    });
                  },
                  activeColor: AppColors.primary,
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          CustomButton(
            text: 'Continue to Payment',
            onPressed: _nextStep,
            isFullWidth: true,
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStepIndicator(),
          const Text(
            'Payment Method',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.divider),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                RadioListTile<String>(
                  title: const Row(
                    children: [
                      Icon(Icons.credit_card, color: AppColors.primary),
                      SizedBox(width: 8),
                      Text('Credit Card'),
                    ],
                  ),
                  value: 'Credit Card',
                  groupValue: _selectedPaymentMethod,
                  onChanged: (value) {
                    setState(() {
                      _selectedPaymentMethod = value!;
                    });
                  },
                  activeColor: AppColors.primary,
                ),
                const Divider(height: 1),
                RadioListTile<String>(
                  title: const Row(
                    children: [
                      Icon(Icons.account_balance, color: AppColors.primary),
                      SizedBox(width: 8),
                      Text('Bank Transfer'),
                    ],
                  ),
                  value: 'Bank Transfer',
                  groupValue: _selectedPaymentMethod,
                  onChanged: (value) {
                    setState(() {
                      _selectedPaymentMethod = value!;
                    });
                  },
                  activeColor: AppColors.primary,
                ),
                const Divider(height: 1),
                RadioListTile<String>(
                  title: const Row(
                    children: [
                      Icon(Icons.attach_money, color: AppColors.primary),
                      SizedBox(width: 8),
                      Text('Cash on Delivery'),
                    ],
                  ),
                  value: 'Cash on Delivery',
                  groupValue: _selectedPaymentMethod,
                  onChanged: (value) {
                    setState(() {
                      _selectedPaymentMethod = value!;
                    });
                  },
                  activeColor: AppColors.primary,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          if (_selectedPaymentMethod == 'Credit Card') ...[
            Form(
              key: _paymentFormKey,
              child: Column(
                children: [
                  CustomInputField(
                    label: 'Card Number',
                    hint: 'Enter card number',
                    controller: _cardNumberController,
                    keyboardType: TextInputType.number,
                    prefixIcon: Icons.credit_card_outlined,
                    isRequired: true,
                  ),
                  const SizedBox(height: 16),
                  CustomInputField(
                    label: 'Card Holder Name',
                    hint: 'Enter name on card',
                    controller: _cardHolderController,
                    prefixIcon: Icons.person_outline,
                    isRequired: true,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: CustomInputField(
                          label: 'Expiry Date',
                          hint: 'MM/YY',
                          controller: _expiryDateController,
                          prefixIcon: Icons.calendar_today_outlined,
                          isRequired: true,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 1,
                        child: CustomInputField(
                          label: 'CVV',
                          hint: 'CVV',
                          controller: _cvvController,
                          keyboardType: TextInputType.number,
                          prefixIcon: Icons.lock_outline,
                          isRequired: true,
                          obscureText: true,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: const Text('Save card for future payments'),
                    value: _savePayment,
                    onChanged: (value) {
                      setState(() {
                        _savePayment = value;
                      });
                    },
                    activeColor: AppColors.primary,
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _previousStep,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(color: AppColors.primary),
                  ),
                  child: const Text('Back'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomButton(
                  text: 'Review Order',
                  onPressed: _nextStep,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummaryStep() {
    final cartProvider = Provider.of<CartProvider>(context);
    
    if (cartProvider.isLoading) {
      return const LoadingWidget();
    }
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStepIndicator(),
          const Text(
            'Order Summary',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Items',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...cartProvider.items.values.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Text(
                          '${item.quantity}x',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(item.name),
                        ),
                        Text(
                          '\$${(item.price * item.quantity).toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  )),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Subtotal'),
                      Text('\$${cartProvider.totalAmount.toStringAsFixed(2)}'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Shipping'),
                      const Text('\$5.99'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Tax'),
                      Text('\$${(cartProvider.totalAmount * 0.08).toStringAsFixed(2)}'),
                    ],
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        '\$${(cartProvider.totalAmount + 5.99 + (cartProvider.totalAmount * 0.08)).toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, color: AppColors.primary),
                      const SizedBox(width: 8),
                      const Text(
                        'Delivery Address',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _currentStep = CheckoutStep.deliveryAddress;
                          });
                        },
                        child: const Text('Change'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(_nameController.text),
                  Text(_addressLine1Controller.text),
                  if (_addressLine2Controller.text.isNotEmpty)
                    Text(_addressLine2Controller.text),
                  Text('${_cityController.text}, ${_stateController.text} ${_zipCodeController.text}'),
                  Text(_phoneController.text),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.payment_outlined, color: AppColors.primary),
                      const SizedBox(width: 8),
                      const Text(
                        'Payment Method',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _currentStep = CheckoutStep.paymentMethod;
                          });
                        },
                        child: const Text('Change'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(_selectedPaymentMethod),
                  if (_selectedPaymentMethod == 'Credit Card')
                    Text('**** **** **** ${_cardNumberController.text.substring(max(0, _cardNumberController.text.length - 4))}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _previousStep,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(color: AppColors.primary),
                  ),
                  child: const Text('Back'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomButton(
                  text: 'Place Order',
                  onPressed: _isPlacingOrder ? null : _nextStep,
                  isLoading: _isPlacingOrder,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderConfirmationStep() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 100,
            ),
            const SizedBox(height: 24),
            const Text(
              'Order Placed Successfully!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              'Your order has been placed successfully. You will receive a confirmation email shortly.',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              'Order ID: #${12345678}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            CustomButton(
              text: 'Continue Shopping',
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.customerHome,
                  (route) => false,
                );
              },
              isFullWidth: true,
            ),
          ],
        ),
      ),
    );
  }
  
  int max(int a, int b) {
    return a > b ? a : b;
  }
}