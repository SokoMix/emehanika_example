import 'package:emehanika_example/core/di/locator.dart';
import 'package:emehanika_example/core/dio/dio_instance.dart';
import 'package:emehanika_example/core/logger/app_logger.dart';
import 'package:emehanika_example/core/logger/app_logger_impl.dart';
import 'package:emehanika_example/features/favourites/data/favourites_shared_prefs.dart';
import 'package:emehanika_example/features/favourites/data/favourites_shared_prefs_impl.dart';

class LocatorRegister {
  const LocatorRegister();

  Future<void> init() async {
    locator.registerSingleton<AppLogger>(AppLoggerImpl());
    locator.registerSingleton<DioInstance>(DioInstance());
    locator.registerSingletonAsync<FavouritesSharedPrefs>(() async {
      final instance = FavouritesSharedPrefsImpl();
      await instance.init();
      return instance;
    });
    await locator.allReady();
  }
}
