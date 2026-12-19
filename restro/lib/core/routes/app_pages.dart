

import 'package:get/get.dart';
import 'package:restro/core/routes/app_routes.dart';
import 'package:restro/features/auth/presentation/pages/forgetPassword.dart';
import 'package:restro/features/auth/presentation/pages/signIn.dart';
import 'package:restro/features/auth/presentation/pages/signup.dart';
import 'package:restro/features/cart/presentation/pages/cart_page.dart';
import 'package:restro/features/dashboard/presentation/pages/home.dart';
import 'package:restro/features/inventory/pages/add_category.dart';
import 'package:restro/features/inventory/pages/add_productscreen.dart';
import 'package:restro/features/inventory/pages/inventory_screen.dart';
import 'package:restro/features/menu/presentation/pages/menu_page.dart';
import 'package:restro/features/orders/auth/presentation/pages/order_screen.dart';
import 'package:restro/features/tables/presentation/page/add_tables.dart';
import 'package:restro/features/tables/presentation/page/tables.dart';
import 'package:restro/navigation/navigation_page.dart';

class AppPages{
  static final pages = [
      GetPage(
          name:Routes.signin,
          page:() => SigninScreen()
      ),
       GetPage(
          name:Routes.signup,
          page:() => SignScreen()
      ),
      GetPage(
          name:Routes.forgetPassword,
          page:() => ForgotPasswordScreen()
      ),
      GetPage(
        name: Routes.home,
        page:() => HomeScreen()
      ),
      GetPage(
        name: Routes.inventory,
        page:() => InventoryScreen()
      ),
      GetPage(
        name: Routes.addProductScreen,
        page:() => AddProductScreen()
      ),
      GetPage(
        name: Routes.addCategoryScreen,
        page:() => AddCategoryScreen()
      ),
      GetPage(
        name: Routes.menu,
        page:() =>  MenuScreen()
      ),
      GetPage(
        name: Routes.cart,
        page:() =>  CartScreen()
      ),
      GetPage(
        name: Routes.navigation,
        page:() =>  MainNavigationScreen()
      ),
      GetPage(
        name: Routes.order,
        page:() =>  OrdersScreen()
      ),
      GetPage(
        name: Routes.table_screen,
        page:() =>  TableScreen()
      ),
       GetPage(
        name: Routes.add_table,
        page:() =>  AddTableScreen()
      )
  ];
}