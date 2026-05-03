import 'package:bloc_test/bloc_test.dart';
import 'package:cycleverse/domain/entities/cart_item.dart';
import 'package:cycleverse/domain/entities/product.dart';
import 'package:cycleverse/domain/repositories/cart_repository.dart';
import 'package:cycleverse/presentation/blocs/cart/cart_bloc.dart';
import 'package:cycleverse/presentation/blocs/cart/cart_event.dart';
import 'package:cycleverse/presentation/blocs/cart/cart_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockCartRepository extends Mock implements CartRepository {}

void main() {
  late MockCartRepository mockCartRepository;
  late CartBloc cartBloc;

  const tProduct = Product(
    id: '1',
    name: 'Test Bike',
    type: 'Road',
    price: 100.0,
    imageUrl: 'assets/test.png',
  );

  const tCartItem = CartItem(product: tProduct, quantity: 1);

  setUp(() {
    mockCartRepository = MockCartRepository();
    cartBloc = CartBloc(cartRepository: mockCartRepository);
  });

  tearDown(() {
    cartBloc.close();
  });

  group('CartBloc', () {
    test('initial state should be CartInitial', () {
      expect(cartBloc.state, equals(CartInitial()));
    });

    blocTest<CartBloc, CartState>(
      'emits [CartLoading, CartLoaded] when LoadCart is added',
      build: () {
        when(() => mockCartRepository.getCartItems())
            .thenAnswer((_) async => [tCartItem]);
        return cartBloc;
      },
      act: (bloc) => bloc.add(LoadCart()),
      expect: () => [
        CartLoading(),
        const CartLoaded(items: [tCartItem]),
      ],
    );

    blocTest<CartBloc, CartState>(
      'emits [CartLoaded] when AddToCart is added',
      build: () {
        when(() => mockCartRepository.addToCart(tProduct, quantity: any(named: 'quantity')))
            .thenAnswer((_) async => {});
        when(() => mockCartRepository.getCartItems())
            .thenAnswer((_) async => [tCartItem]);
        return cartBloc;
      },
      act: (bloc) => bloc.add(const AddToCart(product: tProduct)),
      expect: () => [
        const CartLoaded(items: [tCartItem]),
      ],
    );
  });
}
