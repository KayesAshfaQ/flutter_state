import 'dart:convert';

import '../models/home_models.dart';

/// Synchronous offline JSON payload so live classroom demos never stall on network/assets.
const String dummyHomeJson = r'''
{
  "banners": [
    {
      "id": "b1",
      "title": "11.11 Biggest Sale - Up to 70% Off",
      "subtitle": "Collect vouchers & save extra on top brands",
      "color": "#1E3A8A",
      "icon": "local_offer"
    },
    {
      "id": "b2",
      "title": "Electronics Flash Deals",
      "subtitle": "Hourly price drops on audio & smart gadgets",
      "color": "#6D28D9",
      "icon": "flash_on"
    },
    {
      "id": "b3",
      "title": "Free Delivery Week",
      "subtitle": "Zero shipping fee on orders over ৳299",
      "color": "#BE185D",
      "icon": "local_shipping"
    },
    {
      "id": "b4",
      "title": "DarazMall Super Brand Day",
      "subtitle": "100% authentic products with 14-day return",
      "color": "#0F766E",
      "icon": "verified"
    },
    {
      "id": "b5",
      "title": "Daily Shera Mega Savings",
      "subtitle": "Stackable store discounts up to ৳500 off",
      "color": "#C2410C",
      "icon": "savings"
    }
  ],
  "quickCategories": [
    {"id": "qc1", "label": "Coins", "icon": "monetization_on", "color": "#F59E0B"},
    {"id": "qc2", "label": "Sale Live", "icon": "live_tv", "color": "#E91E63"},
    {"id": "qc3", "label": "Low Price", "icon": "sell", "color": "#F85606"},
    {"id": "qc4", "label": "Official Mobile", "icon": "smartphone", "color": "#2563EB"},
    {"id": "qc5", "label": "Free Delivery", "icon": "local_shipping", "color": "#00A884"},
    {"id": "qc6", "label": "Flash Deals", "icon": "flash_on", "color": "#DC2626"},
    {"id": "qc7", "label": "Beauty", "icon": "face_retouching_natural", "color": "#EC4899"},
    {"id": "qc8", "label": "Fashion", "icon": "checkroom", "color": "#7C3AED"}
  ],
  "vouchers": [
    {"id": "v1", "title": "7% OFF", "subtitle": "Voucher Max", "collected": false},
    {"id": "v2", "title": "৳90 OFF", "subtitle": "Free Shipping", "collected": false}
  ],
  "categories": ["For You", "Mega Deals", "Voucher Max", "Fast Delivery"],
  "products": [
    {
      "id": "p1",
      "name": "1 Pair Baby Knee Pads",
      "price": 83,
      "originalPrice": 150,
      "discount": "-45%",
      "rating": 4.8,
      "sold": "7.3k Sold",
      "category": "For You",
      "badge": "VOUCHER MAX",
      "icon": "child_care",
      "accentColor": "#FB923C",
      "isFlashDeal": false
    },
    {
      "id": "p2",
      "name": "Miyako Electronic Scale",
      "price": 1186,
      "originalPrice": 1480,
      "discount": "-20%",
      "rating": 4.5,
      "sold": "2.7k Sold",
      "category": "Mega Deals",
      "badge": "VOUCHER MAX",
      "icon": "monitor_weight",
      "accentColor": "#2563EB",
      "isFlashDeal": true
    },
    {
      "id": "p3",
      "name": "Savlon Men Shower Gel",
      "price": 140,
      "originalPrice": 165,
      "discount": "-15%",
      "rating": 4.9,
      "sold": "1.2k Sold",
      "category": "Fast Delivery",
      "badge": "FREE DELIVERY",
      "icon": "clean_hands",
      "accentColor": "#059669",
      "isFlashDeal": true
    },
    {
      "id": "p4",
      "name": "Men's Fashionable Vest",
      "price": 496,
      "originalPrice": 710,
      "discount": "-30%",
      "rating": 4.2,
      "sold": "154 Sold",
      "category": "Voucher Max",
      "badge": "FREE DELIVERY",
      "icon": "checkroom",
      "accentColor": "#7C3AED",
      "isFlashDeal": false
    },
    {
      "id": "p5",
      "name": "TWS Wireless Earbuds Pro",
      "price": 890,
      "originalPrice": 1450,
      "discount": "-39%",
      "rating": 4.7,
      "sold": "4.1k Sold",
      "category": "Mega Deals",
      "badge": "VOUCHER MAX",
      "icon": "headphones",
      "accentColor": "#1D4ED8",
      "isFlashDeal": true
    },
    {
      "id": "p6",
      "name": "AMOLED Fitness Smartwatch",
      "price": 1650,
      "originalPrice": 2400,
      "discount": "-31%",
      "rating": 4.6,
      "sold": "980 Sold",
      "category": "Mega Deals",
      "badge": "VOUCHER MAX",
      "icon": "watch",
      "accentColor": "#4338CA",
      "isFlashDeal": true
    },
    {
      "id": "p7",
      "name": "Portable Mini Juicer Blender",
      "price": 620,
      "originalPrice": 890,
      "discount": "-30%",
      "rating": 4.4,
      "sold": "1.9k Sold",
      "category": "Voucher Max",
      "badge": "VOUCHER MAX",
      "icon": "blender",
      "accentColor": "#DB2777",
      "isFlashDeal": true
    },
    {
      "id": "p8",
      "name": "Waterproof Laptop Backpack",
      "price": 790,
      "originalPrice": 1200,
      "discount": "-34%",
      "rating": 4.8,
      "sold": "3.4k Sold",
      "category": "Fast Delivery",
      "badge": "FREE DELIVERY",
      "icon": "backpack",
      "accentColor": "#0F766E",
      "isFlashDeal": false
    },
    {
      "id": "p9",
      "name": "LED Rechargeable Desk Lamp",
      "price": 320,
      "originalPrice": 460,
      "discount": "-30%",
      "rating": 4.5,
      "sold": "2.2k Sold",
      "category": "Voucher Max",
      "badge": "VOUCHER MAX",
      "icon": "lightbulb",
      "accentColor": "#D97706",
      "isFlashDeal": false
    },
    {
      "id": "p10",
      "name": "RGB Mechanical Gaming Keyboard",
      "price": 1490,
      "originalPrice": 2100,
      "discount": "-29%",
      "rating": 4.7,
      "sold": "840 Sold",
      "category": "Mega Deals",
      "badge": "VOUCHER MAX",
      "icon": "keyboard",
      "accentColor": "#6D28D9",
      "isFlashDeal": false
    },
    {
      "id": "p11",
      "name": "Insulated Steel Water Bottle",
      "price": 280,
      "originalPrice": 390,
      "discount": "-28%",
      "rating": 4.6,
      "sold": "5.1k Sold",
      "category": "Fast Delivery",
      "badge": "FREE DELIVERY",
      "icon": "water_bottle",
      "accentColor": "#0284C7",
      "isFlashDeal": false
    },
    {
      "id": "p12",
      "name": "Lightweight Running Sneakers",
      "price": 950,
      "originalPrice": 1590,
      "discount": "-40%",
      "rating": 4.4,
      "sold": "1.6k Sold",
      "category": "For You",
      "badge": "FREE DELIVERY",
      "icon": "sneakers",
      "accentColor": "#EA580C",
      "isFlashDeal": false
    },
    {
      "id": "p13",
      "name": "Electric Coffee Frother Mug",
      "price": 410,
      "originalPrice": 550,
      "discount": "-25%",
      "rating": 4.3,
      "sold": "670 Sold",
      "category": "Voucher Max",
      "badge": "VOUCHER MAX",
      "icon": "coffee_maker",
      "accentColor": "#78350F",
      "isFlashDeal": false
    },
    {
      "id": "p14",
      "name": "Phone Tripod & Ring Light Kit",
      "price": 540,
      "originalPrice": 780,
      "discount": "-31%",
      "rating": 4.7,
      "sold": "2.9k Sold",
      "category": "Fast Delivery",
      "badge": "FREE DELIVERY",
      "icon": "camera_alt",
      "accentColor": "#E11D48",
      "isFlashDeal": false
    }
  ]
}
''';

/// Synchronously decodes [dummyHomeJson] into immutable domain models.
HomeData loadDummyHomeData() {
  final decoded = jsonDecode(dummyHomeJson) as Map<String, dynamic>;
  return HomeData.fromJson(decoded);
}
