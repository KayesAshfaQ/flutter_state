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
