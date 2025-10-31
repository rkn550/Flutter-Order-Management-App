class OrderModel {
  String id;
  String customerName;
  String item;
  int quantity;
  String status;

  OrderModel({
    required this.id,
    required this.customerName,
    required this.item,
    required this.quantity,
    required this.status,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'].toString(),
      customerName: json['customerName'],
      item: json['item'],
      quantity: json['quantity'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerName': customerName,
      'item': item,
      'quantity': quantity,
      'status': status,
    };
  }
}
