import 'package:equatable/equatable.dart';
import 'package:restro/features/tables/data/model/table_model.dart';

class TableState extends Equatable{
  const TableState();

  @override
  List<Object?> get props => [];
}

class TableInitial extends TableState{}

class TableLoading extends TableState{}

class TableAdded extends TableState{}

class TableFetch extends TableState{
  final List<TableModel> tables;
  const TableFetch(this.tables);

  @override
  List<Object?> get props => [tables];
}

class TableFailuer extends TableState{
  final String message;
  const TableFailuer(this.message);

    @override
  List<Object?> get props => [message];
}