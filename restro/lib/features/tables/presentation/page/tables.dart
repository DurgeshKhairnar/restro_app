
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/routes/app_routes.dart';
import 'package:restro/features/inventory/products/presentation/widget/menu_controller.dart'; // menuFab, categoryChips
import 'package:restro/features/inventory/products/presentation/widget/menu_header.dart';
import 'package:restro/features/tables/data/model/table_model.dart';
import 'package:restro/features/tables/presentation/bloc/table_bloc.dart';
import 'package:restro/features/tables/presentation/bloc/table_event.dart';
import 'package:restro/features/tables/presentation/bloc/table_state.dart';
import 'package:restro/features/tables/presentation/widgets/table_cart.dart';


class TableScreen extends StatefulWidget {
  const TableScreen({super.key});

  @override
  State<TableScreen> createState() => _TableScreen();
}

class _TableScreen extends State<TableScreen> {
  static const String _all = 'All';

  // All, Free, Occupied, Reserved
  final List<String> _filters = [_all, ...tableStatuses.map(tableStatusLabel)];
  String _selected = _all;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() => context.read<TableBloc>().add(FetchTableEvent());

  /// pull to refresh: finishes when the bloc has a new result
  Future<void> _refresh() async {
    final bloc = context.read<TableBloc>();
    bloc.add(FetchTableEvent());
    await bloc.stream
        .firstWhere((s) => s is TableFetch || s is TableFailuer)
        .timeout(const Duration(seconds: 12), onTimeout: () => bloc.state);
  }

  /// add (table == null) or edit (table given). Reloads the list when you come back.
  Future<void> _openForm([TableModel? table]) async {
    await Get.toNamed(Routes.add_table, arguments: table);
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: menuFab(
        label: 'Add Table',
        onPressed: () => _openForm(),
      ),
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
            children: [
              menuHeader(
                isCart: false,
                title: 'Tables',
                onBack: () => Navigator.maybePop(context),
                onSearch: () {},
              ),
              Expanded(child: _body()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body() {
    return BlocBuilder<TableBloc, TableState>(
      // Only these states are about the LIST. TableLoading / TableAdded come from
      // other actions and must not replace the list with a spinner.
      buildWhen: (old, current) => current is TableFetch || current is TableFailuer,
      builder: (context, state) {
        if (state is TableFetch) return _list(state.tables);

        if (state is TableFailuer) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(state.message,
                    style: const TextStyle(color: AppColors.textGrey)),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: _load,
                  style:
                      TextButton.styleFrom(foregroundColor: AppColors.orange),
                  child: const Text('Try again'),
                ),
              ],
            ),
          );
        }

        // first load only
        return const Center(
          child: CircularProgressIndicator(color: AppColors.orange),
        );
      },
    );
  }

  Widget _list(List<TableModel> tables) {
  
    final visible = _selected == _all
        ? tables
        : tables.where((t) => tableStatusLabel(t.status) == _selected).toList();

    int count(String status) =>
        tables.where((t) => t.status.toLowerCase() == status).length;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Row(
            children: [
              _Stat(label: 'Free', count: count('free'), status: 'free'),
              const SizedBox(width: 10),
              _Stat(
                  label: 'Occupied',
                  count: count('occupied'),
                  status: 'occupied'),
              const SizedBox(width: 10),
              _Stat(
                  label: 'Reserved',
                  count: count('reserved'),
                  status: 'reserved'),
            ],
          ),
        ),
        categoryChips(
          labels: _filters,
          selected: _selected,
          onSelected: (value) => setState(() => _selected = value),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: RefreshIndicator(
            color: AppColors.orange,
            onRefresh: _refresh,
            child: visible.isEmpty
                // a scrollable child is needed so pull-to-refresh still works
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      const SizedBox(height: 100),
                      _EmptyTables(filtered: tables.isNotEmpty),
                    ],
                  )
                : GridView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                    itemCount: visible.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      mainAxisExtent: 132,   // fixed height: no overflow on any phone
                    ),
                    itemBuilder: (context, index) {
                      final table = visible[index];
                      return TableCard(
                        table: table,
                        onTap: () => _openForm(table),   // tap = edit
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}

/// "3 Free" box at the top
class _Stat extends StatelessWidget {
  final String label;
  final int count;
  final String status;

  const _Stat({required this.label, required this.count, required this.status});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: tableStatusBackground(status),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(
              '$count',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: tableStatusColor(status),
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: tableStatusColor(status),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyTables extends StatelessWidget {
  /// true when tables exist but the selected filter hides them all
  final bool filtered;
  const _EmptyTables({required this.filtered});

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
          child: const Icon(Icons.table_restaurant_rounded,
              size: 46, color: AppColors.orange),
        ),
        const SizedBox(height: 18),
        Text(
          filtered ? 'No tables with this status' : 'No tables yet',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          filtered
              ? 'Choose another filter.'
              : 'Press "Add Table" to create your first table.',
          style: const TextStyle(color: AppColors.textGrey),
        ),
      ],
    );
  }
}