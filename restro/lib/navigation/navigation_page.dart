import 'package:flutter/material.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/features/dashboard/presentation/pages/home.dart';
import 'package:restro/features/orders/auth/presentation/pages/order_screen.dart';


class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _index = 0;

  // tabs that were opened at least once (so each page is built only when first needed)
  final Set<int> _visited = {0};

  // one builder per tab, in the same order as the nav bar items
  late final List<Widget Function()> _pages = [
    () => const HomeScreen(),
    () => const OrdersScreen(),
    () => const _ComingSoon(title: 'Orders', icon: Icons.receipt_long_rounded),
    () => const _ComingSoon(title: 'Profile', icon: Icons.person_rounded),
  ];

  void _select(int index) {
    setState(() {
      _index = index;
      _visited.add(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // on another tab, the system back button returns to the first tab
      // instead of closing the app
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _select(0);
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        // IndexedStack keeps every tab alive: scroll position, selected
        // category chips and the cart do not reset when you switch tabs
        body: IndexedStack(
          index: _index,
          children: List.generate(
            _pages.length,
            (i) => _visited.contains(i) ? _pages[i]() : const SizedBox.shrink(),
          ),
        ),
        bottomNavigationBar: _bottomBar(),
      ),
    );
  }

  Widget _bottomBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.orange.withValues(alpha: 0.10),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: NavigationBarTheme(
        data: NavigationBarThemeData(
          height: 66,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          indicatorColor: AppColors.orangeLight,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? AppColors.orange : AppColors.textGrey,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return IconThemeData(
              color: selected ? AppColors.orange : AppColors.textGrey,
            );
          }),
        ),
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _select,
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.restaurant_menu_outlined),
              selectedIcon: Icon(Icons.restaurant_menu_rounded),
              label: 'Dashboard',
            ),
            const NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long_rounded),
              label: 'Orders',
            ),
            const NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
             const NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  /// Cart icon with the number of items on top.

}

/// Temporary page for tabs you have not built yet.
class _ComingSoon extends StatelessWidget {
  final String title;
  final IconData icon;

  const _ComingSoon({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 96,
              width: 96,
              decoration: BoxDecoration(
                color: AppColors.orangeLight,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Icon(icon, size: 46, color: AppColors.orange),
            ),
            const SizedBox(height: 18),
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 6),
            const Text('Coming soon',
                style: TextStyle(color: AppColors.textGrey)),
          ],
        ),
      ),
    );
  }
}