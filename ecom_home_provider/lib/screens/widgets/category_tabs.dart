import 'package:ecom_home_provider/providers/home_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../theme/app_theme.dart';

class CategoryTabsHeaderDelegate extends SliverPersistentHeaderDelegate {
  const CategoryTabsHeaderDelegate();

  @override
  double get minExtent => 48;

  @override
  double get maxExtent => 48;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return _CategoryTabsBar();
  }

  @override
  bool shouldRebuild(covariant CategoryTabsHeaderDelegate oldDelegate) => true;
}

class _CategoryTabsBar extends StatelessWidget {
  const _CategoryTabsBar({super.key});

  @override
  Widget build(BuildContext context) {

    final categories = context.read<HomeProvider>().categories;

    return Selector<HomeProvider, String>(
      selector: (_, provider) => provider.selectedCategory,
      builder: (context, selectedCategory, _) => Container(
        height: 48,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: AppColors.borderSubtle, width: 0.8),
          ),
        ),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          itemCount: categories.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final category = categories[index];
            final selected = category == selectedCategory;
            return GestureDetector(
              key: Key('category_tab_$category'),
              onTap: () => context.read<HomeProvider>().selectCategory(category),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? AppColors.primaryOrange
                      : AppColors.surfaceBg,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text(
                    category,
                    style: TextStyle(
                      color: selected ? Colors.white : AppColors.textPrimary,
                      fontSize: 12,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
