import 'package:e_commerce_app/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _BagLine {
  _BagLine({
    required this.brand,
    required this.title,
    required this.variant,
    required this.unitPrice,
    required this.image,
  });

  final String brand;
  final String title;
  final String variant;
  final int unitPrice;
  final String image;

  int quantity = 1;

  int get total => unitPrice * quantity;
}

class _CartScreenState extends State<CartScreen> {
  ColorScheme get _colors => Theme.of(context).colorScheme;
  TextTheme get _textTheme => Theme.of(context).textTheme;

  bool isViewDetails = false;

  final List<_BagLine> _lines = [
    _BagLine(
      brand: 'NIKE',
      title: 'Court Low 01',
      variant: 'EU 42 · Terracotta',
      unitPrice: 2800,
      image: '',
    ),
    _BagLine(
      brand: 'SONY',
      title: 'Studio Buds Pro',
      variant: 'Matte Silver',
      unitPrice: 4100,
      image: '',
    ),
    _BagLine(
      brand: 'ZARA',
      title: 'Studio Tote',
      variant: 'Cognac Leather',
      unitPrice: 2950,
      image: '',
    ),
    _BagLine(
      brand: 'DYSON',
      title: 'Opal Desk Lamp',
      variant: 'Brushed Brass',
      unitPrice: 2150,
      image: '',
    ),
  ];

  int get _itemCount => _lines.fold(0, (sum, line) => sum + line.quantity);

  int get _subtotal => _lines.fold(0, (sum, line) => sum + line.total);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Shopping Bag', isBagScreen: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
        child: _lineList(),
      ),
      bottomNavigationBar: _footer(),
    );
  }

  Widget _lineList() {
    return Column(
      children: [
        for (var i = 0; i < _lines.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          _lineCard(i),
        ],
      ],
    );
  }

  Widget _lineCard(int index) {
    final line = _lines[index];

    return Container(
      height: 116,
      decoration: BoxDecoration(
        color: _colors.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _colors.outlineVariant),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: Image.asset(line.image, fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 1),
                        child: Text(
                          line.brand,
                          style: _textTheme.labelSmall?.copyWith(
                            color: _colors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(line.title, style: _textTheme.titleSmall),
                      const SizedBox(height: 3),
                      Text(
                        line.variant,
                        style: _textTheme.bodySmall?.copyWith(
                          color: _colors.onSurfaceVariant,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Text(
                            _money(line.total),
                            style: _textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          _quantityStepper(index),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(top: 12, right: 12, child: _removeButton(index)),
        ],
      ),
    );
  }

  Widget _removeButton(int index) {
    return GestureDetector(
      onTap: () => setState(() => _lines.removeAt(index)),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: _colors.surfaceContainerLow,
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.close, size: 9, color: _colors.onSurface),
      ),
    );
  }

  Widget _quantityStepper(int index) {
    final line = _lines[index];

    return Container(
      width: 78,
      height: 28,
      decoration: BoxDecoration(
        color: _colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _colors.outlineVariant),
      ),
      child: Row(
        children: [
          _stepButton(Icons.remove, () {
            if (line.quantity > 1) {
              setState(() => line.quantity--);
            }
          }),
          Expanded(
            child: Center(
              child: Text(
                '${line.quantity}',
                style: _textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          _stepButton(Icons.add, () => setState(() => line.quantity++)),
        ],
      ),
    );
  }

  Widget _stepButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 33,
        height: 28,
        child: Icon(icon, size: 10, color: _colors.onSurface),
      ),
    );
  }

  Widget _summarySheet() {
    return Visibility(
      visible: isViewDetails,
      child: Container(
        color: _colors.surfaceContainer,
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
        child: Column(
          children: [
            _promoPanel(),
            const SizedBox(height: 14),
            _paymentPanel(),
          ],
        ),
      ),
    );
  }

  Widget _panel({required Widget child, double? height, EdgeInsets? padding}) {
    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: _colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _colors.outlineVariant),
      ),
      child: child,
    );
  }

  Widget _promoPanel() {
    return _panel(
      height: 88,
      padding: const EdgeInsets.fromLTRB(13, 13, 13, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionLabel('PROMO CODE'),
          const SizedBox(height: 8),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.text,
                    style: _textTheme.bodyMedium,
                    decoration: InputDecoration(
                      hintText: 'e.g. PRIME10',
                      filled: true,
                      fillColor: _colors.surfaceContainerLow,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: _colors.outlineVariant),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: _colors.primary,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 67,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _colors.primaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    'Apply',
                    style: _textTheme.labelMedium?.copyWith(
                      color: _colors.onPrimaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return SizedBox(
      height: 15,
      child: Row(
        children: [
          Icon(Icons.local_offer_outlined, size: 15, color: _colors.primary),
          const SizedBox(width: 7),
          Text(
            label,
            style: _textTheme.labelSmall?.copyWith(
              color: _colors.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentPanel() {
    return _panel(
      padding: const EdgeInsets.fromLTRB(13, 15, 13, 13),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Payment Details', style: _textTheme.titleSmall),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  '$_itemCount ITEMS',
                  style: _textTheme.labelSmall?.copyWith(
                    color: _colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          _hairline(),
          const SizedBox(height: 12),
          _infoRow('Items Subtotal', _money(_subtotal)),
          const SizedBox(height: 9),
          _infoRow('Delivery', 'FREE', color: _colors.primary),
          const SizedBox(height: 9),
          _infoRow('VAT (14% Included)', 'EGP 0'),
          const SizedBox(height: 12),
          _hairline(),
          const SizedBox(height: 7),
          Row(
            children: [
              Text(
                'ACCEPTED',
                style: _textTheme.labelSmall?.copyWith(
                  color: _colors.onSurfaceVariant,
                ),
              ),
              const Spacer(),
              _paymentBadge('VISA'),
              const SizedBox(width: 6),
              _paymentBadge('MC'),
              const SizedBox(width: 6),
              _paymentBadge('COD'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _hairline() {
    return Container(height: 1, color: _colors.outlineVariant);
  }

  Widget _infoRow(String label, String value, {Color? color}) {
    return Row(
      children: [
        Text(
          label,
          style: _textTheme.bodySmall?.copyWith(
            color: _colors.onSurfaceVariant,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: _textTheme.bodySmall?.copyWith(
            color: color ?? _colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _paymentBadge(String label) {
    return Container(
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: _textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _footer() {
    return Container(
      decoration: BoxDecoration(
        color: _colors.surfaceContainer,
        border: Border(top: BorderSide(color: _colors.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _summarySheet(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [_promoDetailsLink(), const Spacer(), _orderTotal()],
              ),
            ),
            const SizedBox(height: 14),
            _checkoutButton(),
          ],
        ),
      ),
    );
  }

  Widget _promoDetailsLink() {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: _colors.surfaceContainerLow,
            shape: BoxShape.circle,
            border: Border.all(color: _colors.outlineVariant),
          ),
          child: Icon(
            Icons.local_offer_outlined,
            size: 14,
            color: _colors.primary,
          ),
        ),
        const SizedBox(width: 8),
        TextButton(
          onPressed: () {
            setState(() {
              isViewDetails = !isViewDetails;
            });
          },
          child: Row(
            children: [
              Text(
                'Promo & Details',
                style: _textTheme.labelMedium?.copyWith(color: _colors.primary),
              ),
              SizedBox(width: 5.w),
              Icon(
                isViewDetails
                    ? Icons.keyboard_arrow_down
                    : Icons.keyboard_arrow_up,
                size: 14,
                color: _colors.primary,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _orderTotal() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'ORDER TOTAL',
          style: _textTheme.labelSmall?.copyWith(
            color: _colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          _money(_subtotal),
          style: _textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
    );
  }

  Widget _checkoutButton() {
    return Container(
      height: 48,
      margin: EdgeInsets.fromLTRB(20.w, 0, 20.w, 10.h),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _colors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.lock_outline, size: 15, color: _colors.onPrimary),
          const SizedBox(width: 8),
          Text(
            'Proceed to Checkout',
            style: _textTheme.labelLarge?.copyWith(color: _colors.onPrimary),
          ),
        ],
      ),
    );
  }

  static String _money(int amount) {
    final digits = amount.toString();
    final buffer = StringBuffer('EGP ');

    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(digits[i]);
    }

    return buffer.toString();
  }
}
