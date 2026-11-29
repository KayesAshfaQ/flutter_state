import 'package:ecom_home_provider/providers/home_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/home_models.dart';
import '../../theme/app_theme.dart';

class BannerCaraousel extends StatefulWidget {
  const BannerCaraousel({super.key});

  @override
  State<BannerCaraousel> createState() => _BannerCaraouselState();
}

class _BannerCaraouselState extends State<BannerCaraousel> {
  late final PageController _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('   🔴 Rebuilt Banner Carousel');
    final banners = context.read<HomeProvider>().banners;
    final topPadding = MediaQuery.paddingOf(context).top + 64;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primaryOrange, Color(0xFFFF7A33)],
        ),
      ),
      padding: EdgeInsets.fromLTRB(12, topPadding, 12, 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            PageView.builder(
              key: const Key('banner_page_view'),
              controller: _controller,
              itemCount: banners.length,
              onPageChanged: (index) {
                context.read<HomeProvider>().setBannerIdex(index);
              },
              itemBuilder: (context, index) {
                final banner = banners[index];
                final baseColor = colorFromHex(banner.colorHex);
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [baseColor, baseColor.withValues(alpha: 0.78)],
                    ),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              banner.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              banner.subtitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          iconFromName(banner.iconName),
                          color: Colors.white,
                          size: 34,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            Positioned(
              right: 10,
              bottom: 10,
              child: Selector<HomeProvider, int>(
                selector: (_, provider) => provider.currentBannerIndex,
                builder: (context, currentIndex, _) {
                  return Container(
                    key: const Key('banner_indicator'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${currentIndex + 1}/${banners.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
