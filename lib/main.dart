import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_commerce_v2/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:food_commerce_v2/features/menu/presentation/bloc/menu_bloc.dart';
import 'package:food_commerce_v2/features/navigation/main_wrapper_page.dart';
import 'package:food_commerce_v2/features/order/presentation/bloc/order_bloc.dart';
import 'injection_container.dart' as di;
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/pages/login_page.dart'; // We will create this next
import 'features/admin/presentation/bloc/option/option_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init(); // Initialize GetIt
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => di.sl<AuthBloc>()),
          BlocProvider(create: (_) => di.sl<CartBloc>()),
          BlocProvider(create: (_) => di.sl<MenuBloc>()),
          BlocProvider(create: (_) => di.sl<OrderBloc>()),
          BlocProvider(
            create: (_) => di.sl<OptionBloc>()
              ..add(LoadOptionGroups())
              ..add(LoadOptionValues()),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Commerce V2',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange), useMaterial3: true),
      home: const LoginPage(),
    );
  }
}
