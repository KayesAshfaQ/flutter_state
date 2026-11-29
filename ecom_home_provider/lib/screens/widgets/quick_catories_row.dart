import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/home_models.dart';
import '../../providers/home_provider.dart';
import '../../theme/app_theme.dart';

class QuickCatoriesRow extends StatelessWidget {
  const QuickCatoriesRow({super.key});

  @override
  Widget build(BuildContext context) {
    final quickCategories = context.read<HomeProvider>().quickCategories;

    return Container(
      height: 92,
      margin: const EdgeInsets.only(top: 8),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: quickCategories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final cat = quickCategories[index];
          final color = colorFromHex(cat.colorHex);
          return SizedBox(
            width: 64,
            child: InkWell(
              onTap: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text('${cat.label} tapped'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
              },

              borderRadius: BorderRadius.circular(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      iconFromName(cat.iconName),
                      color: color,
                      size: 22,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    cat.label,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10.5,
                      height: 1.15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
