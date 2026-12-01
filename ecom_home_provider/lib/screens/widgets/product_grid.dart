import 'package:ecom_home_provider/providers/home_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../models/home_models.dart';
import 'product_card.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Selector<HomeProvider, List<Product>>(
      selector: (context, provider) => provider.filteredProduct,
      builder: (context, products, _) => SliverPadding(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
        sliver: SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            mainAxisExtent: 284,
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) => ProductCard(product: products[index]),
            childCount: products.length,
          ),
        ),
      ),
    );
  }
}
