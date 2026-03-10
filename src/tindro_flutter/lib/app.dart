  import 'package:flutter/material.dart';
  import 'core/router/app_router.dart';

  class TindroApp extends StatelessWidget {
    const TindroApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp.router(
        title: 'Tindro',
        debugShowCheckedModeBanner: false,
        routerConfig: appRouter,
      );
    }
  }
