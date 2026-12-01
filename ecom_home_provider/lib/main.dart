import 'package:ecom_home_provider/providers/cart_provider.dart';
import 'package:ecom_home_provider/providers/voucher_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'data/dummy_data.dart';
import 'providers/home_provider.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const EcomDemoApp());
}

class EcomDemoApp extends StatelessWidget {
  const EcomDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final homeData = loadDummyHomeData();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => HomeProvider(homeData)),
        ChangeNotifierProvider(
          create: (context) => VoucherProvider(homeData.vouchers),
        ),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'E-Commerce Provider Demo',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
