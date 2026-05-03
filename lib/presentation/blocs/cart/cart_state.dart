import 'package:equatable/equatable.dart';
import '../../../domain/entities/cart_item.dart';

abstract class CartState extends Equatable {
  const CartState();
  
  @override
  List<Object> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> items;

  const CartLoaded({this.items = const <CartItem>[]});

  double get subtotal => items.fold(0, (total, current) => total + current.totalPrice);
  double get discount => subtotal * 0.30; // Example 30% discount
  double get total => subtotal - discount;

  @override
  List<Object> get props => [items];
}

class CartError extends CartState {
  final String message;

  const CartError({required this.message});

  @override
  List<Object> get props => [message];
}
