import 'package:material_ui/material_ui.dart';

/// Parses a `#RRGGBB` or `#AARRGGBB` hex string into a [Color].
Color colorFromHex(String hex) {
  final cleaned = hex.replaceFirst('#', '').trim();
  final normalized = cleaned.length == 6 ? 'FF$cleaned' : cleaned;
  return Color(int.parse(normalized, radix: 16));
}

/// Maps offline JSON icon names to Material [IconData] without network assets.
IconData iconFromName(String name) {
  return switch (name) {
    'local_offer' => Icons.local_offer_rounded,
    'flash_on' => Icons.flash_on_rounded,
    'local_shipping' => Icons.local_shipping_rounded,
    'verified' => Icons.verified_rounded,
    'savings' => Icons.savings_rounded,
    'monetization_on' => Icons.monetization_on_rounded,
    'live_tv' => Icons.live_tv_rounded,
    'sell' => Icons.sell_rounded,
    'smartphone' => Icons.smartphone_rounded,
    'face_retouching_natural' => Icons.face_retouching_natural_rounded,
    'checkroom' => Icons.checkroom_rounded,
    'child_care' => Icons.child_care_rounded,
    'monitor_weight' => Icons.monitor_weight_rounded,
    'clean_hands' => Icons.clean_hands_rounded,
    'headphones' => Icons.headphones_rounded,
    'watch' => Icons.watch_rounded,
    'blender' => Icons.blender_rounded,
    'backpack' => Icons.backpack_rounded,
    'lightbulb' => Icons.lightbulb_rounded,
    'keyboard' => Icons.keyboard_rounded,
    'water_bottle' => Icons.local_drink_rounded,
    'sneakers' => Icons.directions_run_rounded,
    'coffee_maker' => Icons.coffee_maker_rounded,
    'camera_alt' => Icons.camera_alt_rounded,
    _ => Icons.shopping_bag_rounded,
  };
}

@immutable
class BannerItem {
  const BannerItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.colorHex,
    required this.iconName,
  });

  final String id;
  final String title;
  final String subtitle;
  final String colorHex;
  final String iconName;

  factory BannerItem.fromJson(Map<String, dynamic> json) {
    return BannerItem(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String? ?? 'Tap to explore deals',
      colorHex: json['color'] as String,
      iconName: json['icon'] as String? ?? 'local_offer',
    );
  }
}

@immutable
class QuickCategory {
  const QuickCategory({
    required this.id,
    required this.label,
    required this.iconName,
    required this.colorHex,
  });

  final String id;
  final String label;
  final String iconName;
  final String colorHex;

  factory QuickCategory.fromJson(Map<String, dynamic> json) {
    return QuickCategory(
      id: json['id'] as String,
      label: json['label'] as String,
      iconName: json['icon'] as String,
      colorHex: json['color'] as String,
    );
  }
}

@immutable
class VoucherItem {
  const VoucherItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.collected,
  });

  final String id;
  final String title;
  final String subtitle;
  final bool collected;

  VoucherItem copyWith({bool? collected}) {
    return VoucherItem(
      id: id,
      title: title,
      subtitle: subtitle,
      collected: collected ?? this.collected,
    );
  }

  factory VoucherItem.fromJson(Map<String, dynamic> json) {
    return VoucherItem(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      collected: json['collected'] as bool? ?? false,
    );
  }
}

@immutable
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.discount,
    required this.rating,
    required this.sold,
    required this.category,
    required this.badge,
    required this.iconName,
    required this.accentColorHex,
    required this.isFlashDeal,
  });

  final String id;
  final String name;
  final int price;
  final int originalPrice;
  final String discount;
  final double rating;
  final String sold;
  final String category;
  final String badge;
  final String iconName;
  final String accentColorHex;
  final bool isFlashDeal;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toInt(),
      originalPrice: (json['originalPrice'] as num?)?.toInt() ??
          ((json['price'] as num).toInt() * 1.3).round(),
      discount: json['discount'] as String,
      rating: (json['rating'] as num).toDouble(),
      sold: json['sold'] as String,
      category: json['category'] as String,
      badge: json['badge'] as String,
      iconName: json['icon'] as String? ?? 'shopping_bag',
      accentColorHex: json['accentColor'] as String? ?? '#F85606',
      isFlashDeal: json['isFlashDeal'] as bool? ?? false,
    );
  }
}

@immutable
class HomeData {
  const HomeData({
    required this.banners,
    required this.quickCategories,
    required this.vouchers,
    required this.categories,
    required this.products,
  });

  final List<BannerItem> banners;
  final List<QuickCategory> quickCategories;
  final List<VoucherItem> vouchers;
  final List<String> categories;
  final List<Product> products;

  factory HomeData.fromJson(Map<String, dynamic> json) {
    return HomeData(
      banners: List<BannerItem>.unmodifiable(
        (json['banners'] as List<dynamic>)
            .map((e) => BannerItem.fromJson(e as Map<String, dynamic>)),
      ),
      quickCategories: List<QuickCategory>.unmodifiable(
        (json['quickCategories'] as List<dynamic>)
            .map((e) => QuickCategory.fromJson(e as Map<String, dynamic>)),
      ),
      vouchers: List<VoucherItem>.unmodifiable(
        (json['vouchers'] as List<dynamic>)
            .map((e) => VoucherItem.fromJson(e as Map<String, dynamic>)),
      ),
      categories: List<String>.unmodifiable(
        (json['categories'] as List<dynamic>).map((e) => e as String),
      ),
      products: List<Product>.unmodifiable(
        (json['products'] as List<dynamic>)
            .map((e) => Product.fromJson(e as Map<String, dynamic>)),
      ),
    );
  }
}
