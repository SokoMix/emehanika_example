import 'package:emehanika_example/core/theme/colors.dart';
import 'package:emehanika_example/core/widgets/fade_in_widget.dart';
import 'package:emehanika_example/features/news/presentation/bloc/news_bloc.dart';
import 'package:emehanika_example/features/news/presentation/widgets/category_button.dart';
import 'package:emehanika_example/features/news/presentation/widgets/news_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  final List<Category> categories = Category.values;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<NewsBloc>().add(const NewsEvent.fetchNews());
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      final bloc = context.read<NewsBloc>();
      if (bloc.state.paginationStatus != PaginationStatus.loading &&
          bloc.state.paginationStatus != PaginationStatus.empty) {
        bloc.add(const NewsEvent.fetchNews());
      }
    }
  }

  Future<void> _showSearchDialog() async {
    final TextEditingController searchController = TextEditingController(
      text: context.read<NewsBloc>().state.searchQuery ?? '',
    );
    
    final result = await showDialog<String?>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('News Search'),
        content: TextField(
          controller: searchController,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Enter keywords',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (value) {
            final query = value.trim();
            Navigator.of(context).pop(query.isEmpty ? '' : query);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(
              splashFactory: NoSplash.splashFactory,
              overlayColor: Colors.transparent,
            ),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final query = searchController.text.trim();
              Navigator.of(context).pop(query.isEmpty ? '' : query);
            },
            style: TextButton.styleFrom(
              splashFactory: NoSplash.splashFactory,
              overlayColor: Colors.transparent,
            ),
            child: const Text('Search'),
          ),
        ],
      ),
    );

    if (result != null) {
      final query = result.isEmpty ? null : result;
      if (mounted) {
        context.read<NewsBloc>().add(NewsEvent.setSearchQuery(query));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 7.0),
          child: TextButton(
            onPressed: _showSearchDialog,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, double.infinity),
              splashFactory: NoSplash.splashFactory,
              overlayColor: Colors.transparent,
            ),
            child: SvgPicture.asset('assets/icons/search.svg'),
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox.square(dimension: 20),
          SizedBox(
            height: 44,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) => Padding(
                padding: EdgeInsets.only(right: index == categories.length - 1 ? 19 : 9.0, left: index == 0 ? 19 : 0),
                child: CategoryButton(category: categories[index]),
              ),
            ),
          ),
          const SizedBox.square(dimension: 22),
          Expanded(
            child: BlocBuilder<NewsBloc, NewsState>(
              builder: (context, state) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 19.0),
                  child: ListView.builder(
                    controller: _scrollController,
                    cacheExtent: 2000,
                    itemCount: state.news.length + 1,
                    itemBuilder: (context, index) {
                      if (index == state.news.length) {
                        if (state.paginationStatus == PaginationStatus.loading) {
                          return const Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }
                        return const SizedBox.square(dimension: 112);
                      }
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: FadeInWidget(
                          delay: Duration(milliseconds: index * 50),
                          child: RepaintBoundary(
                            child: NewsWidget(
                              key: ValueKey(state.news[index].urlToImage ?? state.news[index].title),
                              data: state.news[index],
                              index: index,
                            ),
                          ),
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
