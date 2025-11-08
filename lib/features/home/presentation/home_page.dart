import 'package:emehanika_example/core/theme/colors.dart';
import 'package:emehanika_example/features/home/presentation/widgets/home_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          navigationShell,
          Positioned(
            left: 19,
            right: 19,
            bottom: 20,
            child: HomeNavBar(navigationShell: navigationShell),
          ),
        ],
      ),
    );
  }
}
