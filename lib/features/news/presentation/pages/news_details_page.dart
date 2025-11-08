import 'package:cached_network_image/cached_network_image.dart';
import 'package:emehanika_example/core/theme/colors.dart';
import 'package:emehanika_example/core/theme/shadows.dart';
import 'package:emehanika_example/core/theme/text_styles.dart';
import 'package:emehanika_example/features/favourites/presentation/bloc/favourites_bloc.dart';
import 'package:emehanika_example/features/news/domain/news_model.dart';
import 'package:emehanika_example/features/news/presentation/bloc/news_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class NewsDetailsPage extends StatefulWidget {
  const NewsDetailsPage({required this.newsIndex, this.fromFavourites = false, super.key});

  final int newsIndex;
  final bool fromFavourites;

  @override
  State<NewsDetailsPage> createState() => _NewsDetailsPageState();
}

class _NewsDetailsPageState extends State<NewsDetailsPage> {
  late final NewsModel data;
  late final String date;

  @override
  void initState() {
    super.initState();
    if (widget.fromFavourites) {
      data = context.read<FavouritesBloc>().state.news[widget.newsIndex];
    } else {
      data = context.read<NewsBloc>().state.news[widget.newsIndex];
    }
    date = "${data.publishedAt.day}.${data.publishedAt.month}.${data.publishedAt.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          leadingWidth: 44,
          leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: TextButton(
              onPressed: () {
                context.pop();
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, double.infinity),
                splashFactory: NoSplash.splashFactory,
                overlayColor: Colors.transparent,
              ),
              child: SvgPicture.asset('assets/icons/back.svg'),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: BlocBuilder<FavouritesBloc, FavouritesState>(
                builder: (context, state) {
                  final isFav = state.news.contains(data);
                  return TextButton(
                    onPressed: () {
                      if (isFav) {
                        context.read<FavouritesBloc>().add(FavouritesEvent.removeFavourite(news: data));
                      } else {
                        context.read<FavouritesBloc>().add(FavouritesEvent.addFavourite(news: data));
                      }
                    },
                    style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, double.infinity),
                splashFactory: NoSplash.splashFactory,
                overlayColor: Colors.transparent,
              ),
                    child: SvgPicture.asset(
                      isFav ? 'assets/icons/star_selected.svg' : 'assets/icons/star_unselected.svg',
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Text(data.title, style: AppTextStyles.title1),
                if (data.description != null) Text(data.description!, style: AppTextStyles.subtitle1),
                const SizedBox.square(dimension: 24),
                Row(
                  children: [
                    Text(data.source.name, style: AppTextStyles.text2),
                    const Spacer(),
                    Text(date, style: AppTextStyles.text2),
                  ],
                ),
                const SizedBox.square(dimension: 10),
                if (data.urlToImage != null)
                  DecoratedBox(
                    decoration: const BoxDecoration(
                      boxShadow: [AppShadows.basicShadow],
                      borderRadius: BorderRadius.all(Radius.circular(27)),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(27)),
                      child: CachedNetworkImage(
                        imageUrl: data.urlToImage!,
                        cacheKey: data.urlToImage!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: Colors.grey[200],
                          child: const Center(child: SizedBox.shrink()),
                        ),
                        errorWidget: (context, url, error) {
                          return Container(
                            color: Colors.grey[300],
                            alignment: Alignment.center,
                            child: Icon(Icons.broken_image, color: Colors.grey[600]),
                          );
                        },
                      ),
                    ),
                  ),
                const SizedBox.square(dimension: 18),
                if (data.content != null) Text(data.content!, style: AppTextStyles.text1),
                const SizedBox.square(dimension: 70),
              ],
            ),
          ),
        ),
    );
  }
}
