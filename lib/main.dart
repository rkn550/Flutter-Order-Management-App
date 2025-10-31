import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:order_management_app/constant/app_routes.dart';
import 'package:order_management_app/controller/order_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(OrderController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Order Management POC',
      theme: ThemeData(primarySwatch: Colors.indigo),
      initialRoute: AppRoutes.login,
      debugShowCheckedModeBanner: false,
      getPages: AppRoutes.routes,
    );
  }
}
