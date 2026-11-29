import 'package:ecom_home_provider/models/home_models.dart';
import 'package:material_ui/material_ui.dart';

class VoucherProvider extends ChangeNotifier {
  VoucherProvider(List<VoucherItem> initialVoucher)
    : _vouchers = List<VoucherItem>.from(initialVoucher);

  final List<VoucherItem> _vouchers;

  List<VoucherItem> get vouchers => List<VoucherItem>.unmodifiable(_vouchers);

  bool get allCollected =>
      _vouchers.isNotEmpty && _vouchers.every((voucher) => voucher.collected);

  void toggleVoucher(String id) {
    final index = _vouchers.indexWhere((voucher) => voucher.id == id);
    if (index < 0) return;
    final voucher = _vouchers[index];
    _vouchers[index] = voucher.copyWith(collected: !voucher.collected);
    notifyListeners();
  }

  void collectAllVouchers() {
    for (final voucher in _vouchers) {
      _vouchers.add(voucher);
    }
    notifyListeners();
  }

  bool isVoucherCollected(VoucherItem voucher) {
    return vouchers.contains(voucher);
  }
}
