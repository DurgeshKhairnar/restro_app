import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:restro/core/constants/app_colors.dart';
import 'package:restro/core/constants/app_snackBar.dart';
import 'package:restro/core/widgets/textFiled.dart';
import 'package:restro/features/inventory/products/presentation/widget/add_productButton.dart';
import 'package:restro/features/inventory/products/presentation/widget/selection_lable.dart';
import 'package:restro/features/tables/data/model/table_model.dart';
import 'package:restro/features/tables/presentation/bloc/table_bloc.dart';
import 'package:restro/features/tables/presentation/bloc/table_event.dart';
import 'package:restro/features/tables/presentation/bloc/table_state.dart';

class AddTableScreen extends StatefulWidget {
  const AddTableScreen({super.key});

  @override
  State<AddTableScreen> createState() => _AddTableScreenState();
}

class _AddTableScreenState extends State<AddTableScreen> {
  final _nameController = TextEditingController();
  final _seatsController = TextEditingController();

  String _status = 'free';
  bool _saving = false;

  // no bloc: the screen calls the repository directly
  // late final TableRepository _repo =
  //     TableRepository(TableRemoteDataSource(DioClient()));

  // not null = edit mode (Get.toNamed(Routes.addTable, arguments: table))
  final TableModel? table = Get.arguments as TableModel?;

  bool get _isEdit => table != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      _nameController.text = table!.tableNo;
      _seatsController.text = table!.seats.toString();
      _status = tableStatuses.contains(table!.status) ? table!.status : 'free';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _seatsController.dispose();
    super.dispose();
  }

  void loadData(){
     context.read<TableBloc>().add(FetchTableEvent());
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    final name = _nameController.text.trim();
    final seats = int.tryParse(_seatsController.text.trim());

    if (name.isEmpty) {
      AppSnackBar.error('Please enter the table name');
      return;
    }
    if (seats == null || seats < 1 || seats > 100) {
      AppSnackBar.error('Seats must be a whole number from 1 to 100');
      return;
    }

    final newTable = TableModel(tableNo: name, seats: seats.toString(), status: _status);

    setState(() => _saving = true);
      if (_isEdit) {
        // await _repo.updateTable(table!.id!, newTable);
      } else {
        context.read<TableBloc>().add(AddTableEvent(newTable));
      
      }

      if (!mounted) return;
      AppSnackBar.success(_isEdit ? 'Table updated' : 'Table added');
      Get.back(result: true); // tells the previous screen to reload the list
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        foregroundColor: AppColors.textDark,
        title: Text(
          _isEdit ? 'Edit Table' : 'Add Table',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: _formCard(),
        ),
      ),
    );
  }

  Widget _formCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.orange.withValues(alpha: 0.08),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionLabel(
            icon: Icons.table_restaurant_outlined,
            text: 'Table Name',
          ),
          const SizedBox(height: 12),
          customTextField(
            controller: _nameController,
            hintText: 'e.g. Table 1',
            prefixIcon: Icons.table_restaurant_outlined,
          ),
          const SizedBox(height: 22),

          const SectionLabel(icon: Icons.event_seat_outlined, text: 'Seats'),
          const SizedBox(height: 12),
          customTextField(
            controller: _seatsController,
            hintText: 'Number of seats',
            prefixIcon: Icons.event_seat_outlined,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 22),

          const SectionLabel(icon: Icons.flag_outlined, text: 'Status'),
          const SizedBox(height: 12),
          _StatusDropdown(
            value: _status,
            onChanged: (v) => setState(() => _status = v ?? 'free'),
          ),
          const SizedBox(height: 26),

          BlocConsumer<TableBloc, TableState>(
            listener: (context, state) {
              if (state is TableAdded) {
                AppSnackBar.success(
                  _isEdit
                      ? 'Table Updated Successfully'
                      : 'Table Added Successfully',
                );
               // Get.back(); 
              } else if (state is TableFailuer) {
                AppSnackBar.error(state.message);
              }
            },
            builder: (context, state) {
              final loading = state is TableLoading;
              return AddProductButton(
                text: _isEdit ? 'Update Table' : 'Add Table',
                onPressed: loading ? null : _submit, // disabled while loading
                isLoading: loading,
              );
            },
          ),
          ElevatedButton(onPressed:loadData, child: Text('tab'))
        ],
      ),
    );
  }
}

/// same look as your other fields: background fill, AppColors.border outline
class _StatusDropdown extends StatelessWidget {
  final String value;
  final ValueChanged<String?> onChanged;

  const _StatusDropdown({required this.value, required this.onChanged});

  Color _color(String status) {
    switch (status) {
      case 'free':
        return const Color(0xFF2E7D32);
      case 'occupied':
        return const Color(0xFFC62828);
      default:
        return AppColors.orange; // reserved
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          borderRadius: BorderRadius.circular(16),
          dropdownColor: AppColors.background,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.textDark,
          ),
          items: tableStatuses
              .map(
                (s) => DropdownMenuItem(
                  value: s,
                  child: Row(
                    children: [
                      Container(
                        height: 10,
                        width: 10,
                        decoration: BoxDecoration(
                          color: _color(s),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        tableStatusLabel(s),
                        style: const TextStyle(
                          fontSize: 15,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
