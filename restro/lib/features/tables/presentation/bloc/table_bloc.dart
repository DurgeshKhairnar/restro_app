

import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro/features/tables/data/repository/table_repo.dart';
import 'package:restro/features/tables/presentation/bloc/table_event.dart';
import 'package:restro/features/tables/presentation/bloc/table_state.dart';

class TableBloc extends Bloc<TableEvent,TableState>{
  final TableRepository _repo;
  TableBloc(this._repo) : super(TableInitial()){
    on<AddTableEvent>((event,emit)async{
        try{
             emit(TableLoading());
             await _repo.addTable(data: event.data);
             emit(TableAdded());
        } on DioException catch(e){
          emit(TableFailuer(e.message!));
        }catch (e){
            log('add table error: $e');
          emit(TableFailuer(e.toString()));
        }
    });

     on<FetchTableEvent>((event,emit)async{
        try{
             emit(TableLoading());
            final response = await _repo.getTable();
             emit(TableFetch(response));
             emit(TableAdded());
        } on DioException catch(e){
          emit(TableFailuer(e.message!));
        }catch (e){
            log('add table error: $e');
          emit(TableFailuer(e.toString()));
        }
    });
  }
}