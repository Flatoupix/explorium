import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../application/solo_game_controller.dart';
import '../core/localization/app_strings.dart';
import '../core/theme/explorium_theme.dart';
import '../presentation/home/home_screen.dart';

class ExploriumApp extends StatelessWidget {
  const ExploriumApp({
    super.key,
    required this.controller,
    this.initializationError,
    this.others = const [],
  });

  final SoloGameController? controller;
  final Object? initializationError;
  final List<SoloGameController> others;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppStrings.of(context).appName,
      theme: ExploriumTheme.light(),
      darkTheme: ExploriumTheme.dark(),
      themeMode: ThemeMode.system,
      supportedLocales: const [Locale('fr'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: initializationError != null
          ? _InitializationError(error: initializationError!)
          : controller == null
          ? const _LoadingScreen()
          : HomeScreen(controller: controller!, others: others),
    );
  }
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 20),
            Text(strings.loading),
          ],
        ),
      ),
    );
  }
}

class _InitializationError extends StatelessWidget {
  const _InitializationError({required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.explore_off_outlined, size: 56),
                const SizedBox(height: 20),
                Text(
                  strings.initializationError,
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  error.toString(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
