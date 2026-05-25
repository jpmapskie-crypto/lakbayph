import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/lakbay_bottom_nav.dart';

class MainShell extends StatelessWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  static const _routes = ['/home', '/map', '/ai', '/trips', '/profile'];

  int _currentIndex(BuildContext context) {
    final loc = GoRouterState.of(context).uri.toString();
    final i = _routes.indexWhere((r) => loc.startsWith(r));
    return i < 0 ? 0 : i;
  }

  @override
  Widget build(BuildContext context) {
    final i = _currentIndex(context);
    return Scaffold(
      extendBody: true,
      body: child,
      bottomNavigationBar: LakbayBottomNav(
        index: i,
        onChanged: (n) => context.go(_routes[n]),
      ),
    );
  }
}
