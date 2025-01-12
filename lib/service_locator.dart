import 'package:get_it/get_it.dart';
import 'package:testing/data/auth/repository/auth_repo_implement.dart';
import 'package:testing/data/auth/source/auth_firebase.dart';
import 'package:testing/data/category/repo/categoryd.dart';
import 'package:testing/data/order/source/order_firebase_service.dart';
import 'package:testing/data/product/repository/product_repo_implement.dart';
import 'package:testing/data/product/source/product_firebase.dart';
import 'package:testing/data/resell/repo/resell_repo_impl.dart';
import 'package:testing/domain/auth/repository/auth.dart';
import 'package:testing/domain/auth/usecases/get_ages.dart';
import 'package:testing/domain/auth/usecases/get_user.dart';
import 'package:testing/domain/auth/usecases/is_logged_in.dart';
import 'package:testing/domain/auth/usecases/send_password_reset_email.dart';
import 'package:testing/domain/auth/usecases/signin.dart';
import 'package:testing/domain/auth/usecases/signup.dart';
import 'package:testing/domain/category/repo/category.dart';
import 'package:testing/domain/category/usecases/get_category.dart';
import 'package:testing/domain/product%20resell/repository/product_resell.dart';
import 'package:testing/domain/product%20resell/usecases/add_or_remove_fav.dart';
import 'package:testing/domain/product%20resell/usecases/get_categories.dart';
import 'package:testing/domain/product%20resell/usecases/get_fav.dart';
import 'package:testing/domain/product%20resell/usecases/get_product_resell.dart';
import 'package:testing/domain/product%20resell/usecases/get_resell_by_title.dart';
import 'package:testing/domain/product%20resell/usecases/get_resell_bycategoryid.dart';
import 'package:testing/domain/product%20resell/usecases/is_fav.dart';
import 'package:testing/domain/product/repo/prodduct.dart';
import 'package:testing/domain/product/usecases/add_or_remove_favorite_product.dart';
import 'package:testing/domain/product/usecases/get_favorties_products.dart';
import 'package:testing/domain/product/usecases/get_new_product_in.dart';
import 'package:testing/domain/product/usecases/get_product_by_title.dart';
import 'package:testing/domain/product/usecases/get_products_by_category_id.dart';
import 'package:testing/domain/product/usecases/get_top_selling.dart';
import 'package:testing/domain/product/usecases/is_favorite.dart';

import 'data/category/source/category_firebase_service.dart';
import 'data/order/repository/order.dart';
import 'data/resell/source/ResellFirebaseService.dart';
import 'domain/order/repository/order.dart';
import 'domain/order/usecases/add_to_cart.dart';
import 'domain/order/usecases/get_cart_products.dart';
import 'domain/order/usecases/get_orders.dart';
import 'domain/order/usecases/order_registration.dart';
import 'domain/order/usecases/remove_cart_product.dart';
import 'domain/product resell/usecases/create_resell.dart';

//sl = service locator
final sl = GetIt.instance;
Future<void> initializeDependecies() async {
  //
  //service
  sl.registerSingleton<AuthFirebaseService>(
    AuthFirebaseServiceImplement(),
  );
  sl.registerSingleton<CategoryFirebaseService>(
    CategoryFirebaseServiceImpl(),
  );
  sl.registerSingleton<ProductFirebaseService>(
    ProductFirebaseImpl(),
  );
  sl.registerSingleton<OrderFirebaseService>(
    OrderFirebaseServiceImpl(),
  );
  sl.registerSingleton<ResellFirebaseService>(ResellFirebaseServiceImpl());

  //repo
  sl.registerSingleton<AuthRepository>(
    AuthRepositoryImplement(),
  );

  sl.registerSingleton<CategoryRepository>(
    CategoryRepositoryImpl(),
  );
  sl.registerSingleton<ProductRepository>(
    ProductRepositoryImpl(),
  );
  sl.registerSingleton<OrderRepository>(OrderRepositoryImpl());
  sl.registerSingleton<ProductResellRepo>(ResellRepoImpl());

  //use cases
  sl.registerSingleton<SignupUseCase>(
    SignupUseCase(),
  );
  sl.registerSingleton<GetAgesUseCase>(
    GetAgesUseCase(),
  );

  sl.registerSingleton<SigninUseCase>(
    SigninUseCase(),
  );
  sl.registerSingleton<SendPasswordResetEmailUseCase>(
    SendPasswordResetEmailUseCase(),
  );

  sl.registerSingleton<IsLoggedInUseCase>(
    IsLoggedInUseCase(),
  );
  sl.registerSingleton<GetUserUseCase>(
    GetUserUseCase(),
  );
  sl.registerSingleton<GetCategoriesUseCase>(
    GetCategoriesUseCase(),
  );
  sl.registerSingleton<GetTopSellingUseCase>(
    GetTopSellingUseCase(),
  );
  sl.registerSingleton<GetNewProductInUseCase>(
    GetNewProductInUseCase(),
  );
  sl.registerSingleton<GetProductsByCategoryIdUseCase>(
    GetProductsByCategoryIdUseCase(),
  );
  sl.registerSingleton<GetProductsByTitleUseCase>(
    GetProductsByTitleUseCase(),
  );
  sl.registerSingleton<AddToCartUseCase>(AddToCartUseCase());

  sl.registerSingleton<GetCartProductsUseCase>(GetCartProductsUseCase());

  sl.registerSingleton<RemoveCartProductUseCase>(RemoveCartProductUseCase());

  sl.registerSingleton<OrderRegistrationUseCase>(OrderRegistrationUseCase());

  sl.registerSingleton<AddOrRemoveFavoriteProductUseCase>(
      AddOrRemoveFavoriteProductUseCase());

  sl.registerSingleton<IsFavoriteUseCase>(IsFavoriteUseCase());

  sl.registerSingleton<GetFavortiesProductsUseCase>(
      GetFavortiesProductsUseCase());

  sl.registerSingleton<GetOrdersUseCase>(GetOrdersUseCase());
  sl.registerSingleton<CreateResellUseCase>(CreateResellUseCase());
  sl.registerSingleton<GetCategoriesUsecase>(GetCategoriesUsecase());
  sl.registerSingleton<GetProductResellUseCase>(GetProductResellUseCase());
  sl.registerSingleton<GetProductsResellByCategoryIdUseCase>(
    GetProductsResellByCategoryIdUseCase(),
  );
  sl.registerSingleton<GetResellByTitleUseCase>(
    GetResellByTitleUseCase(),
  );
  sl.registerSingleton<AddOrRemoveFavoriteResellUseCase>(
    AddOrRemoveFavoriteResellUseCase(),
  );
  sl.registerSingleton<GetFavouritesUseCase>(
    GetFavouritesUseCase(),
  );
  sl.registerSingleton<IsFavouriteUseCase>(
    IsFavouriteUseCase(),
  );
}
