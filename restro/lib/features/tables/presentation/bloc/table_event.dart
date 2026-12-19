
import 'package:equatable/equatable.dart';
import 'package:restro/features/tables/data/model/table_model.dart';

class TableEvent extends Equatable{
  const TableEvent();

  @override
  List<Object> get props => [];

}

class FetchTableEvent extends TableEvent{}

class AddTableEvent extends TableEvent{
  final TableModel data;
  const AddTableEvent(this.data);

   @override
  List<Object> get props => [data];
}