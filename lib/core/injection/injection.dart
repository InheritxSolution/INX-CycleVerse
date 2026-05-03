import 'package:get_it/get_it.dart';
import '../../data/repositories/mock_cart_repository.dart';
import '../../data/repositories/mock_product_repository.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../domain/repositories/product_repository.dart';
import '../../presentation/blocs/cart/cart_bloc.dart';
import '../../presentation/blocs/product/product_bloc.dart';

final getIt = GetIt.instance;

Future<void> setupInjection() async {
  // Repositories
  getIt.registerLazySingleton<ProductRepository>(() => MockProductRepository());
  getIt.registerLazySingleton<CartRepository>(() => MockCartRepository());

  // Blocs
  getIt.registerFactory(() => ProductBloc(productRepository: getIt()));
  getIt.registerFactory(() => CartBloc(cartRepository: getIt()));
}
