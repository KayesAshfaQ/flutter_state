import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/home_provider.dart';
import '../theme/app_theme.dart';
import 'widgets/banner_caraousel.dart';
import 'widgets/bottom_nav_bar.dart';
import 'widgets/cart_tab_view.dart';
import 'widgets/category_tabs.dart';
import 'widgets/placeholder_tab.dart';
import 'widgets/product_grid.dart';
import 'widgets/quick_catories_row.dart';
import 'widgets/trust_strip.dart';
import 'widgets/vouchers_and_flash_deals.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    debugPrint('🔴 [setState] ENTIRE HomeScreen rebuilt');

    return Scaffold(
      body: Selector<HomeProvider, int>(
        selector: (context, provider) => provider.bottomNavIndex,
        builder: (context, index, _) {
          return switch (index) {
            0 => CustomScrollView(
              key: const PageStorageKey<String>('home_feed_scroll'),
              slivers: [
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 248,
                  toolbarHeight: 60,
                  backgroundColor: AppColors.primaryOrange,
                  titleSpacing: 12,
                  title: _SearchBar(),
                  flexibleSpace: FlexibleSpaceBar(
                    collapseMode: CollapseMode.pin,
                    background: BannerCaraousel(),
                  ),
                ),
                SliverToBoxAdapter(child: TrustStrip()),
                SliverToBoxAdapter(child: QuickCatoriesRow()),
                SliverToBoxAdapter(child: VouchersAndFlashDeals()),
                SliverPersistentHeader(
                  pinned: true,
                  delegate: CategoryTabsHeaderDelegate(),
                ),
                ProductGrid(),
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
              ],
            ),
            1 => PlaceholderTab(
              icon: Icons.chat_bubble_outline_rounded,
              title: 'Messages',
              subtitle: '3 unread seller updates',
            ),
            2 => CartTabView(),
            _ => PlaceholderTab(
              icon: Icons.person_outline_rounded,
              title: 'Account',
              subtitle: 'Orders, wishlist & voucher wallet',
            ),
          };
        },
      ),
      bottomNavigationBar: BottomNavBar(),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  void _showFeedback(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.only(left: 12, right: 4),
      child: Row(
        children: [
          const Icon(
            Icons.search_rounded,
            color: AppColors.textSecondary,
            size: 20,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: GestureDetector(
              onTap: () =>
                  _showFeedback(context, 'Search bar tapped (UI demo)'),
              child: const Text(
                'Search in Daraz...',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: () => _showFeedback(context, 'Camera search tapped'),
            icon: const Icon(
              Icons.camera_alt_outlined,
              color: AppColors.textSecondary,
              size: 19,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            tooltip: 'Visual search',
          ),
          GestureDetector(
            onTap: () => _showFeedback(context, 'Search triggered'),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.accentPink,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'Search',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
