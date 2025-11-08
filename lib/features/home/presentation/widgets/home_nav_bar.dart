import 'package:emehanika_example/core/theme/colors.dart';
import 'package:emehanika_example/core/theme/shadows.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class HomeNavBar extends StatefulWidget {
  const HomeNavBar({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  State<HomeNavBar> createState() => _HomeNavBarState();
}

class _HomeNavBarState extends State<HomeNavBar> {
  @override
  Widget build(BuildContext context) {
    final navigationShell = widget.navigationShell;
    final currentIndex = navigationShell.currentIndex;
    
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(16)),
        border: Border.all(color: AppColors.grey, width: 0.5),
        boxShadow: const [AppShadows.basicShadow],
        color: Colors.white,
      ),
      height: MediaQuery.of(context).size.height * 0.105,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: TextButton(
              onPressed: () {
                if (currentIndex != 0) {
                  navigationShell.goBranch(0);
                }
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, double.infinity),
                splashFactory: NoSplash.splashFactory,
                overlayColor: Colors.transparent,
              ),
              child: SvgPicture.asset(
                'assets/icons/news.svg',
                colorFilter: ColorFilter.mode(
                  currentIndex == 0 ? AppColors.iconSelected : AppColors.iconUnselected,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          Expanded(
            child: TextButton(
              onPressed: () {
                if (currentIndex != 1) {
                  navigationShell.goBranch(1);
                }
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, double.infinity),
                splashFactory: NoSplash.splashFactory,
                overlayColor: Colors.transparent,
              ),
              child: SvgPicture.asset(
                currentIndex == 1 ? 'assets/icons/favourites_selected.svg' : 'assets/icons/favourites_unselected.svg',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
