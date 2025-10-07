import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'repositories/auth_repository.dart';
import 'repositories/product_repository.dart';
import 'repositories/cart_repository.dart';
import 'repositories/api_to_firebase_repository.dart';

import 'cubits/auth/auth_cubit.dart';
import 'cubits/products/products_cubit.dart';
import 'cubits/cart/cart_cubit.dart';

import 'screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => AuthRepository()),
        RepositoryProvider(create: (_) => ProductRepository()),
        RepositoryProvider(create: (_) => CartRepository()),
        RepositoryProvider(create: (_) => ApiToFirebaseRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (ctx) => AuthCubit(ctx.read<AuthRepository>())),
          BlocProvider(
            create: (ctx) =>
                ProductsCubit(ctx.read<ProductRepository>(), ctx.read<ApiToFirebaseRepository>()),
          ),
          BlocProvider(
            create: (ctx) =>
                CartCubit(ctx.read<CartRepository>(), ctx.read<AuthRepository>()),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Store App',
          theme: ThemeData(
            colorSchemeSeed: const Color(0xFF4A47A3),
            useMaterial3: true,
          ),
          home: const SplashScreen(),
        ),
      ),
    );
  }
}
