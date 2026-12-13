class OrderModel{
  final String orderId;
  final double totalAmount;
  final List itemList;
  final String status;

  const OrderModel({
    required this.orderId,
    required this.totalAmount,
    required this.itemList,
    required this.status
    });

   factory OrderModel.fromJson(Map<String,dynamic> json){
    return OrderModel(
      orderId: json['orderId'] ?? '', 
      totalAmount: json['totalAmount'] ?? '', 
      itemList: json['itemList'] ?? [], 
      status: json['status'] ?? ''
      );
   }

   Map<String,dynamic> toMap(){
      return {
        'orderId':orderId,
        'totalAmount':totalAmount,
        'itemList':itemList,
        'status':status
      };
   }
}