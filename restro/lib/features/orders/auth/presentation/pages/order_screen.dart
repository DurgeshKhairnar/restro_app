
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/constants/app_snackBar.dart';
import 'package:restro/core/routes/app_routes.dart';
import 'package:restro/features/cart/data/model/cartModel.dart';
import 'package:restro/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:restro/features/cart/presentation/bloc/cart_event.dart';
import 'package:restro/features/inventory/products/data/model/product_model.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_bloc.dart';
import 'package:restro/features/inventory/products/presentation/bloc/product_state.dart';
import 'package:restro/features/inventory/products/presentation/widget/menu_controller.dart';
import 'package:restro/features/orders/auth/data/model/OrderModel.dart';
import 'package:restro/features/orders/auth/presentation/bloc/order_bloc.dart';
import 'package:restro/features/orders/auth/presentation/bloc/order_event.dart';
import 'package:restro/features/orders/auth/presentation/bloc/order_state.dart';
import 'package:restro/features/orders/auth/presentation/pages/orderCart.dart';
import 'package:restro/features/orders/auth/presentation/pages/orderSheet.dart';   // categoryChips

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  static const String _all = 'All';
  // must match the status values of your order schema enum
  static const List<String> _filters = [_all, 'process', 'check-In'];

  String _selected = _all;

  @override
  void initState() {
    super.initState();
   context.read<OrderBloc>().add(GetOrderEvent());
  }

  /// pull to refresh: finishes when the bloc has a new result
  Future<void> _refresh() async {
    final bloc = context.read<OrderBloc>();
    bloc.add(GetOrderEvent());
    await bloc.stream
        .firstWhere((s) => s is OrderFetch || s is OrderFailuer)
        .timeout(const Duration(seconds: 12), onTimeout: () => bloc.state);
  }

  void _load() => context.read<OrderBloc>().add(GetOrderEvent());

  Future<void> _changeStatus(OrderModel order)async{
    context.read<OrderBloc>().add(ChangeStatustOrderEvent(order.id!));
  }

    Future<void> _editOrder(OrderModel order) async {
    final cartBloc = context.read<CartBloc>();
    final productState = context.read<ProductBloc>().state;
    final products = productState is  ProductSuccess ? productState.products : [];

    final carts = order.itemList.map((i){
      final product = products.where((p) => p.id == i.productId).firstOrNull ??
      Product(
        id:i.productId,
        productImage: i.productImage, 
        productName: i.productName, 
        categoryName:i.categoryName, 
        price: i.price.toString()
       ); 
       return CartModel(product: product,quantity:i.quantity);
    }).toList();
  
    cartBloc.add(EditOrder(order.id!,carts));
     Get.toNamed(Routes.menu);
  }  

  List<OrderModel> _filtered(List<OrderModel> orders) => _selected == _all
      ? orders
      : orders
          .where((o) => o.status.toLowerCase() == _selected.toLowerCase())
          .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFE8CC), AppColors.background],
            stops: [0, 0.28],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Text(
                  'My Orders',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
              ),
              categoryChips(
                labels: _filters,
                selected: _selected,
                onSelected: (value) => setState(() => _selected = value),
              ),
              const SizedBox(height: 12),
              Expanded(child: _body()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body() {
    return BlocConsumer<OrderBloc, OrderState>(
      listener:(context, state){
          if(state is OrderChackIn){
              AppSnackBar.success('Order is Completed');
              _load(); 
          };
          if(state is OrderFailuer) AppSnackBar.success(state.message);
      },
       buildWhen: (old, current) => current is OrderFetch || current is OrderFailuer,
      builder: (context, state) {
        if (state is OrderFetch) {
           final orders = _filtered(state.orders);
          return RefreshIndicator(
            color: AppColors.orange,
            onRefresh: _refresh,
            child: orders.isEmpty
                // a scrollable child is needed so pull-to-refresh still works
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [SizedBox(height: 120), _EmptyOrders()],
                  )
                : ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    itemCount: orders.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final order = orders[index];
                      return OrderCard(
                        order: order,
                        onTap: () => showOrderDetails(context, order),
                        edit:() => _editOrder(order),
                        checkIn:() => _changeStatus(order)
                      );
                    },
                  ),
          );
        }

        if (state is OrderFailuer) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(state.message,
                    style: const TextStyle(color: AppColors.textGrey)),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: (){},
                  style:
                      TextButton.styleFrom(foregroundColor: AppColors.orange),
                  child: const Text('Try again'),
                ),
              ],
            ),
          );
        }

        return const Center(
          child: CircularProgressIndicator(color: AppColors.orange),
        );
      },
    );
  }
}

class _EmptyOrders extends StatelessWidget {
  const _EmptyOrders();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 96,
          width: 96,
          decoration: BoxDecoration(
            color: AppColors.orangeLight,
            borderRadius: BorderRadius.circular(28),
          ),
          child: const Icon(Icons.receipt_long_rounded,
              size: 46, color: AppColors.orange),
        ),
        const SizedBox(height: 18),
        const Text(
          'No orders yet',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 6),
        const Text('Orders you place will show up here.',
            style: TextStyle(color: AppColors.textGrey)),
      ],
    );
  }
}