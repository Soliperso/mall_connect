import 'package:mall_connect/models/deal_model.dart';
import 'package:mall_connect/models/product_model.dart';
import 'package:mall_connect/models/store_model.dart';
import 'package:mall_connect/models/user_model.dart';
import 'package:uuid/uuid.dart';

class MockDataService {
  static final MockDataService _instance = MockDataService._internal();
  factory MockDataService() => _instance;
  MockDataService._internal();

  final Uuid _uuid = const Uuid();
  
  // Mock Users
  List<UserModel> _users = [];
  List<StoreModel> _stores = [];
  List<ProductModel> _products = [];
  List<DealModel> _deals = [];

  // Initialize mock data
  Future<void> initialize() async {
    _createMockUsers();
    _createMockStores();
    _createMockProducts();
    _createMockDeals();
  }

  void _createMockUsers() {
    _users = [
      UserModel(
        id: _uuid.v4(),
        email: 'customer@example.com',
        name: 'John Doe',
        phoneNumber: '+1234567890',
        profileImageUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        role: UserRole.customer,
        favoriteStores: [],
        favoriteDeals: [],
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now(),
      ),
      UserModel(
        id: _uuid.v4(),
        email: 'storeowner@example.com',
        name: 'Jane Smith',
        phoneNumber: '+1987654321',
        profileImageUrl: 'https://randomuser.me/api/portraits/women/1.jpg',
        role: UserRole.storeOwner,
        storeId: 'store1',
        createdAt: DateTime.now().subtract(const Duration(days: 60)),
        updatedAt: DateTime.now(),
      ),
    ];
  }

  void _createMockStores() {
    _stores = [
      StoreModel(
        id: 'store1',
        name: 'Fashion Boutique',
        description: 'Trendy and stylish clothing for all occasions.',
        category: 'Fashion',
        logoUrl: 'https://images.unsplash.com/photo-1516762689617-e1cffcef479d',
        bannerUrl: 'https://images.unsplash.com/photo-1441986300917-64674bd600d8',
        ownerId: _users.firstWhere((user) => user.role == UserRole.storeOwner).id,
        location: 'Level 2, West Wing',
        contactEmail: 'fashion@example.com',
        contactPhone: '+1234567890',
        images: [
          'https://images.unsplash.com/photo-1441986300917-64674bd600d8',
          'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5',
        ],
        operatingHours: {
          'monday': {'open': '09:00', 'close': '21:00'},
          'tuesday': {'open': '09:00', 'close': '21:00'},
          'wednesday': {'open': '09:00', 'close': '21:00'},
          'thursday': {'open': '09:00', 'close': '21:00'},
          'friday': {'open': '09:00', 'close': '22:00'},
          'saturday': {'open': '10:00', 'close': '22:00'},
          'sunday': {'open': '10:00', 'close': '20:00'},
        },
        isFeatured: true,
        createdAt: DateTime.now().subtract(const Duration(days: 60)),
        updatedAt: DateTime.now(),
      ),
      StoreModel(
        id: 'store2',
        name: 'Tech Haven',
        description: 'Latest electronics and gadgets at competitive prices.',
        category: 'Electronics',
        logoUrl: 'https://images.unsplash.com/photo-1491933382434-500287f9b54b',
        bannerUrl: 'https://images.unsplash.com/photo-1498049794561-7780e7231661',
        ownerId: 'mock-owner-id-2',
        location: 'Level 1, East Wing',
        contactEmail: 'tech@example.com',
        contactPhone: '+1987654321',
        images: [
          'https://images.unsplash.com/photo-1498049794561-7780e7231661',
          'https://images.unsplash.com/photo-1519389950473-47ba0277781c',
        ],
        operatingHours: {
          'monday': {'open': '10:00', 'close': '20:00'},
          'tuesday': {'open': '10:00', 'close': '20:00'},
          'wednesday': {'open': '10:00', 'close': '20:00'},
          'thursday': {'open': '10:00', 'close': '20:00'},
          'friday': {'open': '10:00', 'close': '21:00'},
          'saturday': {'open': '10:00', 'close': '21:00'},
          'sunday': {'open': '11:00', 'close': '19:00'},
        },
        isFeatured: true,
        createdAt: DateTime.now().subtract(const Duration(days: 45)),
        updatedAt: DateTime.now(),
      ),
      StoreModel(
        id: 'store3',
        name: 'Home & Decor',
        description: 'Beautiful home furnishings and decor items.',
        category: 'Home',
        logoUrl: 'https://images.unsplash.com/photo-1513161455079-7dc1de15ef3e',
        bannerUrl: 'https://images.unsplash.com/photo-1484101403633-562f891dc89a',
        ownerId: 'mock-owner-id-3',
        location: 'Level 3, North Wing',
        contactEmail: 'home@example.com',
        contactPhone: '+1567891234',
        images: [
          'https://images.unsplash.com/photo-1484101403633-562f891dc89a',
          'https://images.unsplash.com/photo-1556228453-efd6c1ff04f6',
        ],
        operatingHours: {
          'monday': {'open': '09:00', 'close': '20:00'},
          'tuesday': {'open': '09:00', 'close': '20:00'},
          'wednesday': {'open': '09:00', 'close': '20:00'},
          'thursday': {'open': '09:00', 'close': '20:00'},
          'friday': {'open': '09:00', 'close': '21:00'},
          'saturday': {'open': '10:00', 'close': '21:00'},
          'sunday': {'open': '10:00', 'close': '19:00'},
        },
        isFeatured: false,
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now(),
      ),
      StoreModel(
        id: 'store4',
        name: 'Sports Central',
        description: 'Everything for sports enthusiasts and athletes.',
        category: 'Sports',
        logoUrl: 'https://images.unsplash.com/photo-1517649763962-0c623066013b',
        bannerUrl: 'https://images.unsplash.com/photo-1579952363873-27f3bade9f55',
        ownerId: 'mock-owner-id-4',
        location: 'Level 1, South Wing',
        contactEmail: 'sports@example.com',
        contactPhone: '+1456789012',
        images: [
          'https://images.unsplash.com/photo-1579952363873-27f3bade9f55',
          'https://images.unsplash.com/photo-1576267423445-b2e0074d68a4',
        ],
        operatingHours: {
          'monday': {'open': '09:00', 'close': '21:00'},
          'tuesday': {'open': '09:00', 'close': '21:00'},
          'wednesday': {'open': '09:00', 'close': '21:00'},
          'thursday': {'open': '09:00', 'close': '21:00'},
          'friday': {'open': '09:00', 'close': '22:00'},
          'saturday': {'open': '10:00', 'close': '22:00'},
          'sunday': {'open': '10:00', 'close': '20:00'},
        },
        isFeatured: true,
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
        updatedAt: DateTime.now(),
      ),
      StoreModel(
        id: 'store5',
        name: 'Book Nook',
        description: 'A cozy bookstore with a wide selection of books and reading accessories.',
        category: 'Books',
        logoUrl: 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d',
        bannerUrl: 'https://images.unsplash.com/photo-1507842217343-583bb7270b66',
        ownerId: 'mock-owner-id-5',
        location: 'Level 2, East Wing',
        contactEmail: 'books@example.com',
        contactPhone: '+1345678901',
        images: [
          'https://images.unsplash.com/photo-1507842217343-583bb7270b66',
          'https://images.unsplash.com/photo-1521056787327-261c55e58491',
        ],
        operatingHours: {
          'monday': {'open': '10:00', 'close': '20:00'},
          'tuesday': {'open': '10:00', 'close': '20:00'},
          'wednesday': {'open': '10:00', 'close': '20:00'},
          'thursday': {'open': '10:00', 'close': '20:00'},
          'friday': {'open': '10:00', 'close': '21:00'},
          'saturday': {'open': '10:00', 'close': '21:00'},
          'sunday': {'open': '11:00', 'close': '19:00'},
        },
        isFeatured: false,
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        updatedAt: DateTime.now(),
      ),
    ];
  }

  void _createMockProducts() {
    _products = [
      // Fashion Boutique Products
      ProductModel(
        id: _uuid.v4(),
        name: 'Summer Dress',
        description: 'Light and comfortable summer dress perfect for hot days.',
        price: 49.99,
        category: 'Women\'s Clothing',
        quantity: 20,
        storeId: 'store1',
        images: ['https://images.unsplash.com/photo-1515372039744-b8f02a3ae446'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        updatedAt: DateTime.now(),
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Slim Fit Jeans',
        description: 'Classic slim fit jeans that go with everything.',
        price: 59.99,
        category: 'Men\'s Clothing',
        quantity: 30,
        storeId: 'store1',
        images: ['https://images.unsplash.com/photo-1542272604-787c3835535d'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
        updatedAt: DateTime.now(),
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Leather Jacket',
        description: 'Stylish leather jacket for a bold look.',
        price: 129.99,
        category: 'Outerwear',
        quantity: 15,
        storeId: 'store1',
        images: ['https://images.unsplash.com/photo-1551028719-00167b16eac5'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 7)),
        updatedAt: DateTime.now(),
      ),
      
      // Tech Haven Products
      ProductModel(
        id: _uuid.v4(),
        name: 'Wireless Earbuds',
        description: 'High-quality wireless earbuds with noise cancellation.',
        price: 89.99,
        category: 'Audio',
        quantity: 25,
        storeId: 'store2',
        images: ['https://images.unsplash.com/photo-1572569511254-d8f925fe2cbb'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
        updatedAt: DateTime.now(),
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Smart Watch',
        description: 'Fitness tracking and notifications on your wrist.',
        price: 199.99,
        category: 'Wearables',
        quantity: 18,
        storeId: 'store2',
        images: ['https://images.unsplash.com/photo-1579586337278-3befd40fd17a'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 18)),
        updatedAt: DateTime.now(),
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Bluetooth Speaker',
        description: 'Portable speaker with excellent sound quality.',
        price: 79.99,
        category: 'Audio',
        quantity: 22,
        storeId: 'store2',
        images: ['https://images.unsplash.com/photo-1589003077984-894e133dabab'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 12)),
        updatedAt: DateTime.now(),
      ),
      
      // Home & Decor Products
      ProductModel(
        id: _uuid.v4(),
        name: 'Scented Candle Set',
        description: 'Set of 3 scented candles for a cozy atmosphere.',
        price: 29.99,
        category: 'Home Decor',
        quantity: 40,
        storeId: 'store3',
        images: ['https://images.unsplash.com/photo-1603006905003-be475563bc59'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 25)),
        updatedAt: DateTime.now(),
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Throw Pillow Covers',
        description: 'Set of 4 decorative pillow covers in various patterns.',
        price: 39.99,
        category: 'Bedding',
        quantity: 35,
        storeId: 'store3',
        images: ['https://images.unsplash.com/photo-1583847268964-b28dc8f51f92'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 22)),
        updatedAt: DateTime.now(),
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Wall Art Print',
        description: 'Beautiful framed art print for your home.',
        price: 49.99,
        category: 'Wall Decor',
        quantity: 15,
        storeId: 'store3',
        images: ['https://images.unsplash.com/photo-1582574501586-28bd96b5d4f9'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 19)),
        updatedAt: DateTime.now(),
      ),
      
      // Sports Central Products
      ProductModel(
        id: _uuid.v4(),
        name: 'Yoga Mat',
        description: 'Non-slip yoga mat for comfortable practice.',
        price: 24.99,
        category: 'Fitness',
        quantity: 30,
        storeId: 'store4',
        images: ['https://images.unsplash.com/photo-1588286840104-8957b019727f'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 14)),
        updatedAt: DateTime.now(),
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Running Shoes',
        description: 'Lightweight and supportive running shoes.',
        price: 89.99,
        category: 'Footwear',
        quantity: 25,
        storeId: 'store4',
        images: ['https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 11)),
        updatedAt: DateTime.now(),
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Water Bottle',
        description: 'Insulated water bottle to keep your drinks cold.',
        price: 19.99,
        category: 'Accessories',
        quantity: 50,
        storeId: 'store4',
        images: ['https://images.unsplash.com/photo-1602143407151-7111542de6e8'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 8)),
        updatedAt: DateTime.now(),
      ),
      
      // Book Nook Products
      ProductModel(
        id: _uuid.v4(),
        name: 'Bestselling Novel',
        description: 'The latest bestselling fiction novel.',
        price: 14.99,
        category: 'Fiction',
        quantity: 45,
        storeId: 'store5',
        images: ['https://images.unsplash.com/photo-1544947950-fa07a98d237f'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now(),
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Bookmarks Set',
        description: 'Set of 5 beautiful bookmarks for avid readers.',
        price: 9.99,
        category: 'Accessories',
        quantity: 60,
        storeId: 'store5',
        images: ['https://images.unsplash.com/photo-1544032527-63bea57c1f3f'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 28)),
        updatedAt: DateTime.now(),
      ),
      ProductModel(
        id: _uuid.v4(),
        name: 'Reading Light',
        description: 'Clip-on reading light for late night reading.',
        price: 19.99,
        category: 'Accessories',
        quantity: 30,
        storeId: 'store5',
        images: ['https://images.unsplash.com/photo-1572636583595-ebfe0e3fe5c1'],
        isAvailable: true,
        createdAt: DateTime.now().subtract(const Duration(days: 26)),
        updatedAt: DateTime.now(),
      ),
    ];
  }

  void _createMockDeals() {
    _deals = [
      // Fashion Boutique Deals
      DealModel(
        id: _uuid.v4(),
        title: 'Summer Collection 30% Off',
        description: 'Get 30% off on all summer collection items. Limited time offer!',
        storeId: 'store1',
        storeName: 'Fashion Boutique',
        storeLogoUrl: 'https://images.unsplash.com/photo-1516762689617-e1cffcef479d',
        discountPercentage: 30,
        productIds: ['product1', 'product2'],
        imageUrl: 'https://images.unsplash.com/photo-1479064555552-3ef4979f8908',
        startDate: DateTime.now().subtract(const Duration(days: 5)),
        endDate: DateTime.now().add(const Duration(days: 10)),
        status: DealStatus.active,
        isHotDeal: true,
        createdAt: DateTime.now().subtract(const Duration(days: 7)),
        updatedAt: DateTime.now(),
      ),
      
      // Tech Haven Deals
      DealModel(
        id: _uuid.v4(),
        title: 'Weekend Flash Sale',
        description: 'Up to 25% off on selected electronics. This weekend only!',
        storeId: 'store2',
        storeName: 'Tech Haven',
        storeLogoUrl: 'https://images.unsplash.com/photo-1491933382434-500287f9b54b',
        discountPercentage: 25,
        imageUrl: 'https://images.unsplash.com/photo-1550009158-9ebf69173e03',
        startDate: DateTime.now().subtract(const Duration(days: 1)),
        endDate: DateTime.now().add(const Duration(days: 3)),
        status: DealStatus.active,
        isHotDeal: true,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        updatedAt: DateTime.now(),
      ),
      
      // Home & Decor Deals
      DealModel(
        id: _uuid.v4(),
        title: 'Home Makeover Sale',
        description: 'Refresh your space with 20% off home decor items.',
        storeId: 'store3',
        storeName: 'Home & Decor',
        storeLogoUrl: 'https://images.unsplash.com/photo-1513161455079-7dc1de15ef3e',
        discountPercentage: 20,
        imageUrl: 'https://images.unsplash.com/photo-1484101403633-562f891dc89a',
        startDate: DateTime.now().subtract(const Duration(days: 3)),
        endDate: DateTime.now().add(const Duration(days: 12)),
        status: DealStatus.active,
        isHotDeal: false,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        updatedAt: DateTime.now(),
      ),
      
      // Sports Central Deals
      DealModel(
        id: _uuid.v4(),
        title: 'Fitness Equipment Deals',
        description: 'Get fit for less with 15% off all fitness equipment.',
        storeId: 'store4',
        storeName: 'Sports Central',
        storeLogoUrl: 'https://images.unsplash.com/photo-1517649763962-0c623066013b',
        discountPercentage: 15,
        imageUrl: 'https://images.unsplash.com/photo-1579952363873-27f3bade9f55',
        startDate: DateTime.now().add(const Duration(days: 5)),
        endDate: DateTime.now().add(const Duration(days: 20)),
        status: DealStatus.upcoming,
        isHotDeal: false,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        updatedAt: DateTime.now(),
      ),
      
      // Book Nook Deals
      DealModel(
        id: _uuid.v4(),
        title: 'Back to School Book Sale',
        description: 'Prepare for school with 25% off educational books.',
        storeId: 'store5',
        storeName: 'Book Nook',
        storeLogoUrl: 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d',
        discountPercentage: 25,
        imageUrl: 'https://images.unsplash.com/photo-1507842217343-583bb7270b66',
        startDate: DateTime.now().subtract(const Duration(days: 10)),
        endDate: DateTime.now().subtract(const Duration(days: 1)),
        status: DealStatus.expired,
        isHotDeal: false,
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        updatedAt: DateTime.now(),
      ),
    ];
  }

  // Getters for mock data
  List<UserModel> get users => _users;
  List<StoreModel> get stores => _stores;
  List<ProductModel> get products => _products;
  List<DealModel> get deals => _deals;

  // Get featured stores
  List<StoreModel> getFeaturedStores() {
    return _stores.where((store) => store.isFeatured).toList();
  }

  // Get hot deals
  List<DealModel> getHotDeals() {
    return _deals.where((deal) => deal.isHotDeal && deal.status == DealStatus.active).toList();
  }

  // Get products by store
  List<ProductModel> getProductsByStore(String storeId) {
    return _products.where((product) => product.storeId == storeId).toList();
  }

  // Get deals by store
  List<DealModel> getDealsByStore(String storeId) {
    return _deals.where((deal) => deal.storeId == storeId).toList();
  }

  // Get store by ID
  StoreModel? getStoreById(String storeId) {
    try {
      return _stores.firstWhere((store) => store.id == storeId);
    } catch (e) {
      return null;
    }
  }

  // Get product by ID
  ProductModel? getProductById(String productId) {
    try {
      return _products.firstWhere((product) => product.id == productId);
    } catch (e) {
      return null;
    }
  }

  // Get deal by ID
  DealModel? getDealById(String dealId) {
    try {
      return _deals.firstWhere((deal) => deal.id == dealId);
    } catch (e) {
      return null;
    }
  }

  // Get active deals
  List<DealModel> getActiveDeals() {
    return _deals.where((deal) => deal.status == DealStatus.active).toList();
  }

  // Get upcoming deals
  List<DealModel> getUpcomingDeals() {
    return _deals.where((deal) => deal.status == DealStatus.upcoming).toList();
  }

  // Get products by category
  List<ProductModel> getProductsByCategory(String category) {
    return _products.where((product) => product.category == category).toList();
  }

  // Get stores by category
  List<StoreModel> getStoresByCategory(String category) {
    return _stores.where((store) => store.category == category).toList();
  }

  // Search stores
  List<StoreModel> searchStores(String query) {
    final lowercaseQuery = query.toLowerCase();
    return _stores.where((store) => 
      store.name.toLowerCase().contains(lowercaseQuery) ||
      store.description.toLowerCase().contains(lowercaseQuery) ||
      store.category.toLowerCase().contains(lowercaseQuery)
    ).toList();
  }

  // Search products
  List<ProductModel> searchProducts(String query) {
    final lowercaseQuery = query.toLowerCase();
    return _products.where((product) => 
      product.name.toLowerCase().contains(lowercaseQuery) ||
      product.description.toLowerCase().contains(lowercaseQuery) ||
      product.category.toLowerCase().contains(lowercaseQuery)
    ).toList();
  }

  // Search deals
  List<DealModel> searchDeals(String query) {
    final lowercaseQuery = query.toLowerCase();
    return _deals.where((deal) => 
      deal.title.toLowerCase().contains(lowercaseQuery) ||
      deal.description.toLowerCase().contains(lowercaseQuery) ||
      (deal.storeName != null && deal.storeName!.toLowerCase().contains(lowercaseQuery))
    ).toList();
  }
}