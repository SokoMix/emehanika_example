import 'package:emehanika_example/core/theme/colors.dart';
import 'package:emehanika_example/core/theme/text_styles.dart';
import 'package:emehanika_example/features/news/presentation/bloc/news_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryButton extends StatelessWidget {
  CategoryButton({required this.category, super.key});

  final Category category;
  late final String label = category.toString();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewsBloc, NewsState>(
      builder: (context, state) {
        bool isSelected = state.category == category;

        return SizedBox(
          width: 114,
          height: 44,
          child: TextButton(
            onPressed: () {
              context.read<NewsBloc>().add(NewsEvent.chooseCategory(category: isSelected ? null : category));
            },
            style: TextButton.styleFrom(
              backgroundColor: isSelected ? AppColors.categorySelected : AppColors.categoryUnselected,
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(22))),
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, double.infinity),
              splashFactory: NoSplash.splashFactory,
              overlayColor: Colors.transparent,
            ),
            child: Text('${label.substring(label.indexOf('.')+1)[0].toUpperCase()}${label.substring(label.indexOf('.')+2)}', style: AppTextStyles.text3.copyWith(color: AppColors.white, letterSpacing: 0)),
          ),
        );
      },
    );
  }
}
