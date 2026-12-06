import 'package:get_it/get_it.dart';
import 'package:petshop/core/network/api_client.dart';
import 'package:petshop/core/session/session_store.dart';
import 'package:petshop/features/auth/application/login_use_case.dart';
import 'package:petshop/features/auth/domain/auth_repository.dart';
import 'package:petshop/features/auth/infrastructure/auth_repository_impl.dart';
import 'package:petshop/features/auth/infrastructure/remote/auth_api.dart';
import 'package:petshop/features/auth/presentation/login_view_model.dart';
import 'package:petshop/features/cart/presentation/cart_view_model.dart';
import 'package:petshop/features/favorites/application/add_favorite_use_case.dart';
import 'package:petshop/features/favorites/application/get_favorites_use_case.dart';
import 'package:petshop/features/favorites/application/remove_favorite_use_case.dart';
import 'package:petshop/features/favorites/domain/favorite_repository.dart';
import 'package:petshop/features/favorites/infrastructure/favorite_repository_impl.dart';
import 'package:petshop/features/favorites/infrastructure/local/app_database.dart';
import 'package:petshop/features/favorites/infrastructure/local/favorite_dao.dart';
import 'package:petshop/features/favorites/presentation/favorites_view_model.dart';
import 'package:petshop/features/home/presentation/home_page.dart';
import 'package:petshop/features/products/application/get_products_use_case.dart';
import 'package:petshop/features/products/domain/product_repository.dart';
import 'package:petshop/features/products/infrastructure/product_repository_impl.dart';
import 'package:petshop/features/products/infrastructure/remote/product_api.dart';
import 'package:petshop/features/products/presentation/product_detail_view_model.dart';
import 'package:petshop/features/products/presentation/products_view_model.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // Core
  getIt.registerLazySingleton<SessionStore>(() => SessionStore());
  getIt.registerLazySingleton<ApiClient>(
    () => ApiClient(session: getIt<SessionStore>()),
  );
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());

  // Auth
  getIt.registerLazySingleton<AuthApi>(() => AuthApi(client: getIt<ApiClient>()));
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      api: getIt<AuthApi>(),
      session: getIt<SessionStore>(),
    ),
  );
  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(repository: getIt<AuthRepository>()),
  );
  getIt.registerFactory<LoginViewModel>(
    () => LoginViewModel(login: getIt<LoginUseCase>()),
  );

  // Products
  getIt.registerLazySingleton<ProductApi>(
    () => ProductApi(client: getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(api: getIt<ProductApi>()),
  );
  getIt.registerLazySingleton<GetProductsUseCase>(
    () => GetProductsUseCase(repository: getIt<ProductRepository>()),
  );
  getIt.registerLazySingleton<ProductsViewModel>(
    () => ProductsViewModel(getProducts: getIt<GetProductsUseCase>()),
  );
  getIt.registerFactory<ProductDetailViewModel>(() => ProductDetailViewModel());

  // Favorites
  getIt.registerLazySingleton<FavoriteDao>(
    () => FavoriteDao(appDatabase: getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(dao: getIt<FavoriteDao>()),
  );
  getIt.registerLazySingleton<GetFavoritesUseCase>(
    () => GetFavoritesUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<AddFavoriteUseCase>(
    () => AddFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<RemoveFavoriteUseCase>(
    () => RemoveFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<FavoritesViewModel>(
    () => FavoritesViewModel(
      getFavorites: getIt<GetFavoritesUseCase>(),
      addFavorite: getIt<AddFavoriteUseCase>(),
      removeFavorite: getIt<RemoveFavoriteUseCase>(),
    ),
  );

  // Cart (in memory)
  getIt.registerLazySingleton<CartViewModel>(() => CartViewModel());

  // Home
  getIt.registerFactory<HomePage>(
    () => HomePage(
      productsViewModel: getIt<ProductsViewModel>(),
      favoritesViewModel: getIt<FavoritesViewModel>(),
      cartViewModel: getIt<CartViewModel>(),
    ),
  );
}
