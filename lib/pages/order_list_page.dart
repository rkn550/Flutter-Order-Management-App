import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:order_management_app/controller/order_controller.dart';
import 'package:order_management_app/model/order_model.dart';

class OrderListPage extends StatelessWidget {
  const OrderListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<OrderController>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: const Text('Orders'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ctrl.fetchOrders(),
          ),
        ],
      ),
      body: Obx(() {
        if (ctrl.loading.value && ctrl.orders.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (ctrl.orders.isEmpty) {
          return const Center(child: Text('No orders yet!'));
        }
        return ListView.builder(
          itemCount: ctrl.orders.length,
          itemBuilder: (context, index) {
            final o = ctrl.orders[index];
            return ListTile(
              title: Text('${o.customerName} - ${o.item}'),
              subtitle: Text('Qty: ${o.quantity} • ${o.status}'),
              trailing: PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'delete') {
                    ctrl.deleteOrder(o.id);
                  } else {
                    ctrl.updateOrderStatus(o.id, value);
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(value: 'Pending', child: Text('Pending')),
                  const PopupMenuItem(
                    value: 'Accepted',
                    child: Text('Accepted'),
                  ),
                  const PopupMenuItem(value: 'Shipped', child: Text('Shipped')),
                  const PopupMenuItem(
                    value: 'Delivered',
                    child: Text('Delivered'),
                  ),
                  const PopupMenuDivider(),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Text('Delete', style: TextStyle(color: Colors.red)),
                  ),
                ],
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        onPressed: () => _showAddDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    final ctrl = Get.find<OrderController>();
    final formKey = GlobalKey<FormState>();
    String name = '';
    String item = '';
    int qty = 1;

    Get.dialog(
      AlertDialog(
        title: const Text('Add Order'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Customer Name',
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                onSaved: (v) => name = v!,
              ),
              const SizedBox(height: 20),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Item',
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                onSaved: (v) => item = v!,
              ),
              const SizedBox(height: 20),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Quantity',
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                keyboardType: TextInputType.number,
                initialValue: '1',
                onSaved: (v) => qty = int.tryParse(v ?? '1') ?? 1,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? false) {
                formKey.currentState?.save();
                ctrl.addOrder(
                  OrderModel(
                    id: '0',
                    customerName: name,
                    item: item,
                    quantity: qty,
                    status: 'Pending',
                  ),
                );
                Get.back();
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
