import 'package:emehanika_example/core/di/locator.dart';
import 'package:emehanika_example/core/di/locator_registrator.dart';
import 'package:emehanika_example/core/router/router.dart';
import 'package:emehanika_example/features/favourites/data/favourites_shared_prefs.dart';
import 'package:emehanika_example/features/favourites/presentation/bloc/favourites_bloc.dart';
import 'package:emehanika_example/features/news/data/news_api.dart';
import 'package:emehanika_example/features/news/presentation/bloc/news_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await const LocatorRegister().init();
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => NewsBloc(newsApi: locator<NewsApi>())),
        BlocProvider(create: (_) => FavouritesBloc(favouritesSharedPrefs: locator<FavouritesSharedPrefs>())),
      ],
      child: MaterialApp.router(routerConfig: router),
    );
  }
}
