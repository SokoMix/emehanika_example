import 'package:emehanika_example/core/theme/colors.dart';
import 'package:emehanika_example/core/widgets/fade_in_widget.dart';
import 'package:emehanika_example/features/favourites/presentation/bloc/favourites_bloc.dart';
import 'package:emehanika_example/features/news/presentation/widgets/news_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavouritesPage extends StatefulWidget {
  const FavouritesPage({super.key});

  @override
  State<FavouritesPage> createState() => _FavouritesPageState();
}

class _FavouritesPageState extends State<FavouritesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const SizedBox.square(dimension: 35),
      ),
      body: Column(
        children: [
          const SizedBox.square(dimension: 20),
          Expanded(
            child: BlocBuilder<FavouritesBloc, FavouritesState>(
              builder: (context, state) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 19.0),
                  child: ListView.builder(
                    itemCount: state.news.length + 1,
                    itemBuilder: (context, index) {
                      if (index == state.news.length) return const SizedBox.square(dimension: 112);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: FadeInWidget(
                          delay: Duration(milliseconds: index * 50),
                          child: NewsWidget(data: state.news[index], index: index, isFavourite: true),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
