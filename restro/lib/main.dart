import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro/app.dart';
import 'package:restro/core/network/dio_client.dart';
import 'package:restro/core/routes/app_routes.dart';
import 'package:restro/core/utils/token_storage.dart';
import 'package:restro/features/auth/data/datasources/AuthDataSource.dart';
import 'package:restro/features/auth/data/repository/authRepositry.dart';
import 'package:restro/features/auth/presentation/bloc/forgetPassword/fp_bloc.dart';
import 'package:restro/features/auth/presentation/bloc/signIn/signIn_bloc.dart';
import 'package:restro/features/auth/presentation/bloc/signUp/auth_bloc.dart';
import 'package:restro/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:restro/features/inventory/categories/data/datasources/categoryDataSource.dart';
import 'package:restro/features/inventory/categories/data/repository/categoryRepositry.dart';
import 'package:restro/features/inventory/categories/presentation/bloc/category_bloc.dart';
import 'package:restro/features/inventory/categories/presentation/bloc/category_event.dart';
import 'package:restro/features/inventory/products/data/datasource/product_datasource.dart';
import 'package:restro/features/inventory/products/data/repository/products_respo.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_bloc.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_event.dart';
import 'package:restro/features/orders/auth/data/datasources/orderDataSource.dart';
import 'package:restro/features/orders/auth/data/repository/orderRepositry.dart';
import 'package:restro/features/orders/auth/presentation/bloc/order_bloc.dart';
import 'package:restro/features/orders/auth/presentation/bloc/order_event.dart';
import 'package:restro/features/tables/data/datasource/tableDataSource.dart';
import 'package:restro/features/tables/data/repository/table_repo.dart';
import 'package:restro/features/tables/presentation/bloc/table_bloc.dart';
import 'package:restro/features/tables/presentation/bloc/table_event.dart';

void main() async{
    WidgetsFlutterBinding.ensureInitialized();
  final tokenStorage = TokenStorage();
  final token = await tokenStorage.getAccessToken();
  final dioClient = DioClient();
  final authRepo = AuthRepository(AuthDataSource(dioClient),tokenStorage);
  final productRepo = ProductRepository(ProductDataSource(dioClient));
  final categoryRepo = CategoryRepository(CategoryDataSource(dioClient));
  final orderRepo = OrderRepositry(OrderDataSource(dioClient));
  final tableRepo = TableRepository(TableDataSource(dioClient));
  

  runApp(MultiBlocProvider(
   providers:[
      BlocProvider(create:(_) => SignInBloc(authRepo)),
      BlocProvider(create:(_) => SignUpBloc(authRepo)),
      BlocProvider(create:(_) => ForgetPasswordBloc(authRepo)),
      BlocProvider(create:(_) => ProductBloc(productRepo)..add(LoadedProduct())),
      BlocProvider(create:(_) => CategoryBloc(categoryRepo)..add(FetchCategory())),
      BlocProvider(create:(_) => CartBloc()),
      BlocProvider(create:(_) => OrderBloc(orderRepo)..add(GetOrderEvent())),
      BlocProvider(create:(_) => TableBloc(tableRepo)..add(FetchTableEvent())),
    ],
    child: MyApp(initailRoutes: token != null ? Routes.navigation : Routes.signin),));  
}




