import 'package:equatable/equatable.dart';

/// must match the status enum in the backend table schema
const List<String> tableStatuses = ['free', 'occupied', 'reserved'];

String tableStatusLabel(String status) {
  switch (status.toLowerCase()) {
    case 'free':
      return 'Free';
    case 'occupied':
      return 'Occupied';
    case 'reserved':
      return 'Reserved';
    default:
      return status.isEmpty ? 'Unknown' : status;
  }
}

class TableModel extends Equatable {
  final String? id;
  final String tableNo;
  final String seats;
  final String status;

  const TableModel({
    this.id,
    required this.tableNo,
    required this.seats,
    this.status = 'free',
  });

  factory TableModel.fromJson(Map<String, dynamic> json) {
    return TableModel(
      id:(json['_id'] ?? '').toString(),
      tableNo: (json['tableNo'] ?? '').toString(),
      seats: (json['seats'] ?? '').toString(),
      status: (json['status'] ?? 'free').toString(),
    );
  }

  /// plain map for Dio (the server adds the id)
  Map<String, dynamic> toJson() => {
        'tableNo': tableNo,
        'seats': seats,
        'status': status,
      };

  @override
  List<Object?> get props => [id, tableNo, seats, status];
}