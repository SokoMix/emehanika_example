import 'package:emehanika_example/core/di/locator.dart';
import 'package:emehanika_example/core/dio/dio_instance.dart';
import 'package:emehanika_example/core/logger/app_logger.dart';
import 'package:emehanika_example/core/logger/app_logger_impl.dart';
import 'package:emehanika_example/features/favourites/data/favourites_shared_prefs.dart';
import 'package:emehanika_example/features/favourites/data/favourites_shared_prefs_impl.dart';
import 'package:emehanika_example/features/news/data/news_api.dart';
import 'package:emehanika_example/features/news/data/news_api_impl.dart';

class LocatorRegister {
  const LocatorRegister();

  Future<void> init() async {
    locator.registerLazySingleton<AppLogger>(() => AppLoggerImpl());
    locator.registerSingleton<DioInstance>(DioInstance());
    locator.registerSingletonAsync<FavouritesSharedPrefs>(() async {
      final instance = FavouritesSharedPrefsImpl();
      await instance.init();
      return instance;
    });
    locator.registerSingleton<NewsApi>(NewsApiImpl());
    await locator.allReady();
  }
}
