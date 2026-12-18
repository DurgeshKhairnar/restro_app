import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/routes/app_routes.dart';
import 'package:restro/features/dashboard/presentation/widget/homeAppbar.dart';
import 'package:restro/features/dashboard/presentation/widget/quickAction.dart';
import 'package:restro/features/dashboard/presentation/widget/recentOrder.dart';
import 'package:restro/features/dashboard/presentation/widget/sectionHeder.dart';
import 'package:restro/features/dashboard/presentation/widget/stateRow.dart';
import 'package:restro/features/dashboard/presentation/widget/welcomeBanner.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final int _currentIndex = 0;

  // Sample data - replace with your bloc / API data.
  // final List<Map<String, String>> _recentOrders = const [
  //   {
  //     'id': '#ORD-001',
  //     'status': 'Completed',
  //     'amount': '₹450',
  //     'time': '2 mins ago',
  //     'image': ' ',
  //   },
  //   {
  //     'id': '#ORD-002',
  //     'status': 'Pending',
  //     'amount': '₹320',
  //     'time': '15 mins ago',
  //     'image': ' ',
  //   },
  // ];

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      // floatingActionButton: homeFab(onPressed: () {
            
      // }),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      // bottomNavigationBar: homeBottomBar(
      //   currentIndex: _currentIndex,
      //   onTap: (index) => setState(() => _currentIndex = index),
      // ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFE8CC), AppColors.background],
            stops: [0, 0.35],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                homeAppBar(
                  onMenuTap: () {},
                  onNotificationTap: () {},
                ),

                const SizedBox(height: 10),

                welcomeBanner(
                  greeting: _greeting(),
                  message: 'Delicious food,\ngreat mood!',
                ),

                const SizedBox(height: 20),

                statsRow(),

                const SizedBox(height: 28),

                sectionHeader(title: 'Quick Actions', onSeeAll: () {}),
                const SizedBox(height: 14),
                quickActions(
                  onAddProduct: () => Get.toNamed(Routes.inventory),
                  onBookTable: ()  => Get.toNamed(Routes.table_screen),
                  onViewOrders: () {},
                  onManageMenu: () => Get.toNamed(Routes.menu),
                ),

                const SizedBox(height: 28),

                sectionHeader(title: 'Recent Orders', onSeeAll: () {}),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: []
                        .map(
                          (order) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: recentOrderTile(
                              orderId: order['id']!,
                              status: order['status']!,
                              amount: order['amount']!,
                              time: order['time']!,
                              imagePath: order['image']!,
                              onTap: () {},
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}