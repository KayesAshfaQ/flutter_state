import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:ecom_home_provider/main.dart';

void main() {
  Future<void> setMobileViewport(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() async {
      await tester.binding.setSurfaceSize(null);
      tester.view.resetDevicePixelRatio();
    });
  }

  testWidgets('UI interactions and scrolling work without overflow', (
    WidgetTester tester,
  ) async {
    await setMobileViewport(tester);
    await tester.pumpWidget(const EcomDemoApp());

    // Initial state checks
    expect(find.text('1/5'), findsOneWidget);
    expect(find.text('Collect All'), findsOneWidget);
    expect(find.byKey(const Key('cart_badge')), findsNothing);

    // Swipe banner from 1/5 to 2/5
    await tester.drag(
      find.byKey(const Key('banner_page_view')),
      const Offset(-350, 0),
    );
    await tester.pumpAndSettle();
    expect(find.text('2/5'), findsOneWidget);

    // Collect all vouchers
    await tester.ensureVisible(find.byKey(const Key('collect_all_vouchers')));
    await tester.tap(find.byKey(const Key('collect_all_vouchers')));
    await tester.pump();
    expect(find.text('Collected ✓'), findsOneWidget);

    // Scroll down to pin category tabs and tap Mega Deals
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -450));
    await tester.pumpAndSettle();
    expect(find.text('1 Pair Baby Knee Pads'), findsOneWidget);

    await tester.tap(find.byKey(const Key('category_tab_Mega Deals')));
    await tester.pumpAndSettle();

    expect(find.text('Miyako Electronic Scale'), findsAtLeastNWidgets(1));
    expect(find.text('1 Pair Baby Knee Pads'), findsNothing);

    // Add Miyako Electronic Scale (p2) to cart
    await tester.ensureVisible(find.byKey(const Key('add_to_cart_p2')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('add_to_cart_p2')));
    await tester.pump();
    expect(find.byKey(const Key('cart_badge')), findsOneWidget);
    expect(find.text('1'), findsOneWidget);

    // Switch to Cart tab and verify item + total price
    await tester.tap(find.text('Cart'));
    await tester.pumpAndSettle();
    expect(find.text('My Cart (1)'), findsOneWidget);
    expect(find.text('Miyako Electronic Scale'), findsOneWidget);
    expect(find.text('৳1186'), findsAtLeastNWidgets(1));
  });

  testWidgets('Tapping a single Heart rebuilds the entire HomeScreen tree', (
    WidgetTester tester,
  ) async {
    await setMobileViewport(tester);

    final logs = <String>[];
    final originalDebugPrint = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) {
      if (message != null) {
        logs.add(message);
      }
    };
    addTearDown(() => debugPrint = originalDebugPrint);

    await tester.pumpWidget(const EcomDemoApp());
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -480));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('heart_p1')));
    await tester.pumpAndSettle();
    logs.clear();

    // Single interaction: tap Heart on Baby Knee Pads (p1)
    await tester.tap(find.byKey(const Key('heart_p1')));
    await tester.pump();

    expect(
      logs.any((l) => l.contains('[setState] ENTIRE HomeScreen rebuilt')),
      isTrue,
    );
    expect(logs.any((l) => l.contains('Rebuilt Banner Carousel')), isTrue);
    expect(logs.any((l) => l.contains('Rebuilt Trust Strip')), isTrue);
    expect(logs.any((l) => l.contains('Rebuilt Voucher Section')), isTrue);
    expect(logs.any((l) => l.contains('Rebuilt Category Tabs')), isTrue);
    expect(
      logs.any((l) => l.contains('Rebuilt Product Card: 1 Pair Baby Knee Pads')),
      isTrue,
    );
    expect(logs.any((l) => l.contains('Rebuilt BottomNavBar')), isTrue);
  });
}
