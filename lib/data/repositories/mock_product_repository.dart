import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

class MockProductRepository implements ProductRepository {
  final List<Product> _products = const [
    Product(
      id: '1',
      imageUrl: 'assets/cycle2.png',
      name: 'PEUGEOT-LR01',
      type: 'Road Bike',
      price: 1999.99,
      description: 'The LR01 uses the same design as the most iconic bikes from PEUGEOT Cycles\' 130-year history and combines it with agile, dynamic performance that\'s perfectly suited to navigating today\'s cities. As well as a lugged steel frame and iconic PEUGEOT black-and-white chequer design, this city bike also features a 16-speed Shimano Claris drivetrain.',
    ),
    Product(
      id: '2',
      imageUrl: 'assets/helmet.png',
      name: 'SMITH-Trade',
      type: 'Road-Helmet',
      price: 120.00,
      description: 'Aerodynamic, lightweight helmet designed for maximum protection and comfort.',
    ),
    Product(
      id: '3',
      imageUrl: 'assets/cycle3.png',
      name: 'PILOT-CHROMOLY 520',
      type: 'Road Bike',
      price: 3999.99,
      description: 'High-performance chromoly steel frame road bike designed for serious cyclists.',
    ),
    Product(
      id: '4',
      imageUrl: 'assets/cycle.png',
      name: 'SMITH-CHROMOLY 780',
      type: 'Road Bike',
      price: 4999.99,
      description: 'Premium carbon fiber frame with advanced aerodynamics for professional racing.',
    ),
  ];

  @override
  Future<Product?> getProductById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Product>> getProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _products;
  }
}
