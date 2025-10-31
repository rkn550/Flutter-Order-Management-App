import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:order_management_app/pages/login_page.dart';
import 'package:order_management_app/pages/order_list_page.dart';

class AppRoutes {
  static const String login = '/login';
  static const String orders = '/orders';

  static final List<GetPage> routes = [
    GetPage(name: login, page: () => const LoginPage()),
    GetPage(name: orders, page: () => const OrderListPage()),
    
  ];
}
