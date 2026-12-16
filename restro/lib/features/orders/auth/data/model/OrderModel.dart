import 'package:equatable/equatable.dart';

double _toDouble(dynamic value) =>
    value is num ? value.toDouble() : double.tryParse('$value') ?? 0;

class OrderItemModel extends Equatable {
  final String productId;
  final String productName;
  final String productImage;
  final String categoryName;
  final double price;
  final int quantity;

  const OrderItemModel({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.categoryName,
    required this.price,
    required this.quantity,
  });

  double get total => price * quantity;

  // accepts both shapes the server may send:
  //   { productId, productName, price, quantity }
  //   { product: { _id, productName, price }, quantity }
  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    final product = json['product'] is Map
        ? Map<String, dynamic>.from(json['product'] as Map)
        : json;

    return OrderItemModel(
      productId: (product['_id'] ?? json['productId'] ?? '').toString(),
      productName:
          (product['productName'] ?? json['productName'] ?? '').toString(),
      productImage :(product['productImage'] ?? json['productImage'] ?? '').toString(),
      categoryName:(product['categoryName'] ?? json['categoryName'] ?? '').toString(),
      price: _toDouble(json['price'] ?? product['price']),
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
        'productId': productId,
        'productName':productName,
        'productImage':productImage,
        'categoryName':categoryName,
        'price':price,
        'quantity': quantity,
      };

  @override
  List<Object?> get props => [productId, productName, price, quantity];
}

class OrderModel extends Equatable {
  final String? id;
  final String orderId;
  final double totalAmount;
  final List<OrderItemModel> itemList;
  final String status;
  final String createdAt;

  const OrderModel({
     this.id,
    required this.orderId,
    required this.totalAmount,
    required this.itemList,
    required this.status,
   this.createdAt = '',
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    final rawItems = json['itemList'] ?? json['items'];

    return OrderModel(
      id:json['_id'].toString(),
      orderId: (json['orderId'] ?? json['_id'] ?? '').toString(),
      totalAmount: _toDouble(json['totalAmount']),
      itemList: rawItems is List
          ? rawItems
              .map((e) =>
                  OrderItemModel.fromJson(Map<String, dynamic>.from(e as Map)))
              .toList()
          : <OrderItemModel>[],
      status: (json['status'] ?? '').toString(),
      createdAt:(json['createdAt'] ?? '').toString(),
    );
  }

  /// Everything as plain maps, so Dio can encode it.
  Map<String, dynamic> toMap() => {
        'orderId': orderId,
        'totalAmount': totalAmount,
        'itemList': itemList.map((i) => i.toMap()).toList(),
        'status': status,
      };

  @override
  List<Object?> get props => [id,orderId, totalAmount, itemList, status];
}