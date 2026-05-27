import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'core/providers/app_state.dart';
import 'core/router/app_router.dart';
import 'core/state/auth_store.dart';
import 'core/state/notifications_store.dart';
import 'core/state/places_store.dart';
import 'core/state/reviews_store.dart';
import 'core/state/trips_store.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  final appState = AppState();
  await appState.load();

  final placesStore = PlacesStore();
  final tripsStore = TripsStore();
  final reviewsStore = ReviewsStore();
  final authStore = AuthStore();
  final notificationsStore = NotificationsStore();

  // Restore the previously signed-in user (if any) before mounting the app
  // so the splash/router can decide where to send them.
  await authStore.restore();
  notificationsStore.setUser(authStore.user?.id);

  // Fire-and-forget initial loads. Screens still handle their own loading UI.
  unawaited(placesStore.load());
  unawaited(tripsStore.load());
  unawaited(reviewsStore.load());
  unawaited(notificationsStore.load());

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: appState),
        ChangeNotifierProvider.value(value: placesStore),
        ChangeNotifierProvider.value(value: tripsStore),
        ChangeNotifierProvider.value(value: reviewsStore),
        ChangeNotifierProvider.value(value: authStore),
        ChangeNotifierProvider.value(value: notificationsStore),
      ],
      child: const LakbayApp(),
    ),
  );
}

class LakbayApp extends StatelessWidget {
  const LakbayApp({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return MaterialApp.router(
      title: 'LakbayPH',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: state.themeMode,
      locale: state.locale,
      supportedLocales: const [
        Locale('en'),
        Locale('fil'),
        Locale('tl'),
      ],
      routerConfig: AppRouter.router,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(state.textScale),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
