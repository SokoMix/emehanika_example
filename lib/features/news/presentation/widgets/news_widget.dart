import 'package:cached_network_image/cached_network_image.dart';
import 'package:emehanika_example/core/theme/colors.dart';
import 'package:emehanika_example/core/theme/shadows.dart';
import 'package:emehanika_example/core/theme/text_styles.dart';
import 'package:emehanika_example/features/favourites/presentation/bloc/favourites_bloc.dart';
import 'package:emehanika_example/features/news/domain/news_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class NewsWidget extends StatelessWidget {
  const NewsWidget({required this.data, required this.index, this.isFavourite = false, super.key});

  final NewsModel data;
  final int index;
  final bool isFavourite;

  @override
  Widget build(BuildContext context) {
    final dt = data.publishedAt;
    final date = "${dt.day}.${dt.month}.${dt.year}";

    return GestureDetector(
      onTap: () {
        context.pushNamed(
          'details',
          pathParameters: {'id': "$index"},
          queryParameters: isFavourite ? {'fromFavourites': 'true'} : {},
        );
      },
      child: Container(
        height: 112,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          boxShadow: const [AppShadows.basicShadow],
          border: Border.all(color: AppColors.grey, width: 0.5),
          color: AppColors.white,
        ),
        child: Row(
          children: [
            if (data.urlToImage != null)
              Flexible(
                flex: 108,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
                  child: CachedNetworkImage(
                    imageUrl: data.urlToImage!,
                    cacheKey: data.urlToImage!,
                    height: double.infinity,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    fadeInDuration: Duration.zero,
                    fadeOutDuration: Duration.zero,
                    maxWidthDiskCache: 9999,
                    maxHeightDiskCache: 9999,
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

            Flexible(
              flex: 199,
              child: Padding(
                padding: const EdgeInsets.only(left: 12, right: 11, top: 5, bottom: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(child: Text(data.title, style: AppTextStyles.title2, overflow: TextOverflow.ellipsis)),
                        if (isFavourite)
                          BlocBuilder<FavouritesBloc, FavouritesState>(
                            builder: (context, state) {
                              return TextButton(
                                onPressed: () {
                                  context.read<FavouritesBloc>().add(FavouritesEvent.removeFavourite(news: data));
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: const Size(0, 0),
                                  splashFactory: NoSplash.splashFactory,
                                  overlayColor: Colors.transparent,
                                ),
                                child: SvgPicture.asset('assets/icons/star_selected.svg', width: 33, height: 32),
                              );
                            },
                          ),
                      ],
                    ),
                    Text(data.description ?? '', style: AppTextStyles.subtitle2, overflow: TextOverflow.ellipsis),
                    const Spacer(),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text(date, style: AppTextStyles.text3),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
