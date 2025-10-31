import 'package:get/get.dart';
import 'package:order_management_app/model/order_model.dart';
import '../mock_api.dart';

class OrderController extends GetxController {
  final _api = MockApi();
  var orders = <OrderModel>[].obs;
  var loading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    loading.value = true;
    orders.value = await _api.fetchOrders();
    loading.value = false;
  }

  Future<void> addOrder(OrderModel order) async {
    loading.value = true;
    final newOrder = await _api.createOrder(order.toJson());
    orders.insert(0, newOrder);
    loading.value = false;
  }

  Future<void> updateOrderStatus(String id, String status) async {
    loading.value = true;
    await _api.updateOrder(id, {'status': status});
    await fetchOrders();
    loading.value = false;
  }

  Future<void> deleteOrder(String id) async {
    loading.value = true;
    await _api.deleteOrder(id);
    orders.removeWhere((o) => o.id == id);
    loading.value = false;
  }
}
