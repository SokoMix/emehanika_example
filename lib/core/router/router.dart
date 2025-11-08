import 'package:emehanika_example/features/favourites/presentation/favourites_page.dart';
import 'package:emehanika_example/features/home/presentation/home_page.dart';
import 'package:emehanika_example/features/news/presentation/pages/news_details_page.dart';
import 'package:emehanika_example/features/news/presentation/pages/news_page.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  initialLocation: '/news',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => HomePage(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [GoRoute(path: '/news', builder: (context, state) => const NewsPage())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/favourites', builder: (context, state) => const FavouritesPage())],
        ),
        // NewsPage(),
        // FavouritesPage(),
      ],
    ),
    GoRoute(
      path: '/details/:id',
      name: 'details',
      builder: (context, state) => NewsDetailsPage(
        newsIndex: int.parse(state.pathParameters['id']!),
        fromFavourites: state.uri.queryParameters['fromFavourites'] == 'true',
      ),
    ),
  ],
);
