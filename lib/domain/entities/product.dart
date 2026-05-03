import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String name;
  final String type;
  final double price;
  final String imageUrl;
  final String description;

  const Product({
    required this.id,
    required this.name,
    required this.type,
    required this.price,
    required this.imageUrl,
    this.description = '',
  });

  @override
  List<Object?> get props => [id, name, type, price, imageUrl, description];
}
