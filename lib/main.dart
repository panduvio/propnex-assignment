import 'package:flutter/material.dart';
import 'package:propnex_assignment/core/router/app_router.dart';
import 'package:propnex_assignment/core/themes/app_themes.dart';
import 'package:propnex_assignment/dependency_injection.dart';
import 'package:propnex_assignment/presentation/provider/product_provider.dart';
import 'package:provider/provider.dart';

void main() {
  setUp();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ProductProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: AppRouter.router,
      title: 'Flutter Demo',
      themeMode: ThemeMode.system,
      darkTheme: AppThemes.darkTheme,
      theme: AppThemes.lightTheme,
    );
  }
}
