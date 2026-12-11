import 'package:flutter/material.dart';
import 'app_router.dart';

void main() {
  final appRouter = AppRouter();
  runApp(MyApp(appRouter:appRouter));
}
class MyApp extends StatelessWidget {
  final AppRouter appRouter;

  const MyApp ({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter.config(),
    );
  }

  
}