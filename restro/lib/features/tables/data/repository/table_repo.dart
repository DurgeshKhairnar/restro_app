
import 'package:restro/core/network/app_handleError.dart';
import 'package:restro/features/tables/data/datasource/tableDataSource.dart';
import 'package:restro/features/tables/data/model/table_model.dart';

class TableRepository{
  final TableDataSource _datasource;
  const TableRepository(this._datasource);

  Future<void>addTable({required TableModel data})async{
    try{
      await _datasource.addTable(data: data);
    }catch (e){
      throw handleError(e);
    }
  }

   Future<List<TableModel>>getTable()async{
    try{
      return await _datasource.getTable();
    }catch (e){
      throw handleError(e);
    }
  }
  
}