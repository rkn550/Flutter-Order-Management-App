import 'dart:async';
import 'package:order_management_app/model/order_model.dart';

class MockApi {
  static final MockApi _instance = MockApi._internal();
  factory MockApi() => _instance;

  MockApi._internal() {
    _orders = [
      OrderModel(
        id: '1',
        customerName: 'Alice',
        item: 'Shirt',
        quantity: 2,
        status: 'Pending',
      ),
      OrderModel(
        id: '2',
        customerName: 'Bob',
        item: 'Shoes',
        quantity: 1,
        status: 'Accepted',
      ),
    ];
  }

  late List<OrderModel> _orders;
  int _nextId = 3;

  Future<List<OrderModel>> fetchOrders() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _orders.map((e) => OrderModel.fromJson(e.toJson())).toList();
  }

  Future<OrderModel> createOrder(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final order = OrderModel(
      id: (_nextId++).toString(),
      customerName: data['customerName'],
      item: data['item'],
      quantity: data['quantity'],
      status: 'Pending',
    );
    _orders.add(order);
    return order;
  }

  Future<OrderModel> updateOrder(String id, Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final idx = _orders.indexWhere((o) => o.id == id);
    if (idx != -1) {
      final o = _orders[idx];
      _orders[idx] = OrderModel(
        id: o.id,
        customerName: data['customerName'] ?? o.customerName,
        item: data['item'] ?? o.item,
        quantity: data['quantity'] ?? o.quantity,
        status: data['status'] ?? o.status,
      );
    }
    return _orders[idx];
  }

  Future<void> deleteOrder(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _orders.removeWhere((o) => o.id == id);
  }
}
