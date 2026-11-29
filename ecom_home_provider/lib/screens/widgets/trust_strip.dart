import 'package:material_ui/material_ui.dart';

import '../../theme/app_theme.dart';

class TrustStrip extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('   🔴 Rebuilt Trust Strip (static widget!)');
    const items = [
      (Icons.verified_user_outlined, 'Safe Payment'),
      (Icons.bolt_rounded, 'Fast Delivery'),
      (Icons.assignment_return_outlined, 'Free Return'),
    ];

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 10, 12, 4),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.borderSubtle, width: 0.8),
      ),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0)
              Container(width: 1, height: 14, color: AppColors.borderSubtle),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    items[i].$1,
                    size: 14,
                    color: AppColors.freeDeliveryTeal,
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      items[i].$2,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
