import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'services/api.dart';
import 'views/login_page.dart';
import 'views/orders_page.dart';

final apiProvider = Provider<ApiClient>((ref) => throw UnimplementedError());
final authProvider = StateProvider<Map<String, dynamic>?>((ref) => null);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final api = await ApiClient.create();
  final prefs = await SharedPreferences.getInstance();
  final userJson = prefs.getString('user');

  runApp(ProviderScope(
    overrides: [apiProvider.overrideWithValue(api)],
    child: MyApp(initialUser: userJson),
  ));
}

class MyApp extends ConsumerWidget {
  final String? initialUser;
  const MyApp({super.key, this.initialUser});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Delivery App',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const Root(),
    );
  }
}

class Root extends ConsumerWidget {
  const Root({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    if (auth == null) return const LoginPage();
    return const OrdersPage();
  }
}
