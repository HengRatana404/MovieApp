import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const CartScreen(),
    );
  }
}

class CartItem {
  final String id;
  final String name;
  final String brand;
  final String imageUrl;
  final double price;
  int quantity;
  final String size;

  CartItem({
    required this.id,
    required this.name,
    required this.brand,
    required this.imageUrl,
    required this.price,
    required this.quantity,
    required this.size,
  });
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  static const Color _bg = Color(0xFF0D0D0D);
  static const Color _surface = Color(0xFF1A1A1A);
  static const Color _card = Color(0xFF222222);
  static const Color _accent = Color(0xFFE8C97E);
  static const Color _accentSoft = Color(0x26E8C97E);
  static const Color _textPrimary = Color(0xFFF5F5F0);
  static const Color _textSecondary = Color(0xFF888880);
  static const Color _divider = Color(0xFF2A2A2A);
  static const Color _danger = Color(0xFFE05252);

  final List<CartItem> _items = [
    CartItem(
      id: '1',
      name: 'Silk Wrap Dress',
      brand: 'MAISON MARGIELA',
      imageUrl:
          'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=300&q=80',
      price: 429.00,
      quantity: 1,
      size: 'S',
    ),
    CartItem(
      id: '2',
      name: 'Leather Crossbody',
      brand: 'BOTTEGA VENETA',
      imageUrl:
          'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=300&q=80',
      price: 1190.00,
      quantity: 1,
      size: 'ONE SIZE',
    ),
    CartItem(
      id: '3',
      name: 'Cashmere Knit Top',
      brand: 'THE ROW',
      imageUrl:
          'https://images.unsplash.com/photo-1571945153237-4929e783af4a?auto=format&fit=crop&w=300&q=80',
      price: 875.00,
      quantity: 2,
      size: 'M',
    ),
  ];

  bool _promoApplied = false;
  final TextEditingController _promoController = TextEditingController();

  double get _subtotal =>
      _items.fold(0, (sum, item) => sum + item.price * item.quantity);
  double get _discount => _promoApplied ? _subtotal * 0.15 : 0;
  double get _shipping => _subtotal > 500 ? 0 : 25;
  double get _total => _subtotal - _discount + _shipping;

  void _increment(CartItem item) => setState(() => item.quantity++);

  void _decrement(CartItem item) {
    if (item.quantity > 1) {
      setState(() => item.quantity--);
    }
  }

  void _remove(CartItem item) {
    final index = _items.indexOf(item);
    setState(() => _items.remove(item));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: _surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Text(
          '${item.name} removed',
          style: const TextStyle(color: _textPrimary, fontFamily: 'Georgia'),
        ),
        action: SnackBarAction(
          label: 'UNDO',
          textColor: _accent,
          onPressed: () {
            setState(() => _items.insert(index, item));
          },
        ),
      ),
    );
  }

  void _applyPromo() {
    if (_promoController.text.trim().toUpperCase() == 'LUXE15') {
      setState(() => _promoApplied = true);
      _showPromoSuccess();
    } else {
      _showPromoError();
    }
  }

  void _showPromoSuccess() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF1E2E1E),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: const Text(
          '✓ 15% discount applied',
          style: TextStyle(color: Color(0xFF7EC87E), fontFamily: 'Georgia'),
        ),
      ),
    );
  }

  void _showPromoError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF2E1E1E),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: const Text(
          'Invalid promo code',
          style: TextStyle(color: _danger, fontFamily: 'Georgia'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: _items.isEmpty ? _buildEmptyState() : _buildContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: _bg,
        border: Border(bottom: BorderSide(color: _divider, width: 1)),
      ),
      child: Row(
        children: [
          _iconBtn(
            Icons.arrow_back_ios_new_rounded,
            () => Navigator.maybePop(context),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'MY CART',
                  style: TextStyle(
                    color: _textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 3,
                    fontFamily: 'Georgia',
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${_items.length} items selected',
                  style: const TextStyle(
                    color: _textSecondary,
                    fontSize: 12,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          _iconBtn(Icons.favorite_border_rounded, () {}),
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _divider),
        ),
        child: Icon(icon, color: _textPrimary, size: 18),
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              if (_subtotal <= 500) _buildShippingBanner(),
              if (_subtotal <= 500) const SizedBox(height: 20),
              ..._items.map((item) => _buildCartCard(item)),
              const SizedBox(height: 24),
              _buildPromoSection(),
              const SizedBox(height: 24),
              _buildOrderSummary(),
              const SizedBox(height: 100),
            ],
          ),
        ),
        _buildCheckoutBar(),
      ],
    );
  }

  Widget _buildShippingBanner() {
    final remaining = 500 - _subtotal;
    final progress = _subtotal / 500;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _accentSoft,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _accent.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.local_shipping_outlined,
                color: _accent,
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                'Add \$${remaining.toStringAsFixed(0)} more for free shipping',
                style: const TextStyle(
                  color: _accent,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              backgroundColor: _accent.withValues(alpha: 0.15),
              valueColor: const AlwaysStoppedAnimation<Color>(_accent),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartCard(CartItem item) {
    return Dismissible(
      key: Key(item.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => _remove(item),
      background: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: _danger.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _danger.withValues(alpha: 0.4)),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Icon(
          Icons.delete_outline_rounded,
          color: _danger,
          size: 24,
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: _card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _divider),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(
                  item.imageUrl,
                  width: 90,
                  height: 110,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 90,
                    height: 110,
                    color: _surface,
                    child: const Icon(
                      Icons.image_outlined,
                      color: _textSecondary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.brand,
                      style: const TextStyle(
                        color: _accent,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.name,
                      style: const TextStyle(
                        color: _textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Georgia',
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _surface,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: _divider),
                      ),
                      child: Text(
                        'Size: ${item.size}',
                        style: const TextStyle(
                          color: _textSecondary,
                          fontSize: 11,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: _surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: _divider),
                          ),
                          child: Row(
                            children: [
                              _stepperBtn(Icons.remove, () => _decrement(item)),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                ),
                                child: Text(
                                  '${item.quantity}',
                                  style: const TextStyle(
                                    color: _textPrimary,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              _stepperBtn(Icons.add, () => _increment(item)),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '\$${(item.price * item.quantity).toStringAsFixed(0)}',
                              style: const TextStyle(
                                color: _textPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Georgia',
                              ),
                            ),
                            if (item.quantity > 1)
                              Text(
                                '\$${item.price.toStringAsFixed(0)} each',
                                style: const TextStyle(
                                  color: _textSecondary,
                                  fontSize: 11,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepperBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: _textSecondary, size: 16),
      ),
    );
  }

  Widget _buildPromoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'PROMO CODE',
          style: TextStyle(
            color: _textSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: _card,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: _promoApplied
                        ? _accent.withValues(alpha: 0.5)
                        : _divider,
                  ),
                ),
                child: TextField(
                  controller: _promoController,
                  enabled: !_promoApplied,
                  style: const TextStyle(
                    color: _textPrimary,
                    letterSpacing: 2,
                    fontFamily: 'Georgia',
                  ),
                  decoration: InputDecoration(
                    hintText: _promoApplied ? 'LUXE15 applied ✓' : 'Enter code',
                    hintStyle: TextStyle(
                      color: _promoApplied ? _accent : _textSecondary,
                      letterSpacing: 1,
                      fontSize: 13,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    prefixIcon: Icon(
                      _promoApplied
                          ? Icons.check_circle_outline
                          : Icons.local_offer_outlined,
                      color: _promoApplied ? _accent : _textSecondary,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: _promoApplied ? null : _applyPromo,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: _promoApplied ? _surface : _accent,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  _promoApplied ? 'APPLIED' : 'APPLY',
                  style: TextStyle(
                    color: _promoApplied ? _textSecondary : _bg,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ORDER SUMMARY',
            style: TextStyle(
              color: _textSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 16),
          _summaryRow('Subtotal', '\$${_subtotal.toStringAsFixed(2)}'),
          if (_promoApplied) ...[
            const SizedBox(height: 10),
            _summaryRow(
              'Discount (15%)',
              '-\$${_discount.toStringAsFixed(2)}',
              isAccent: true,
            ),
          ],
          const SizedBox(height: 10),
          _summaryRow(
            'Shipping',
            _shipping == 0 ? 'FREE' : '\$${_shipping.toStringAsFixed(2)}',
            isAccent: _shipping == 0,
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: _divider),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'TOTAL',
                style: TextStyle(
                  color: _textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2,
                ),
              ),
              Text(
                '\$${_total.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: _accent,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Georgia',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isAccent = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: _textSecondary, fontSize: 14),
        ),
        Text(
          value,
          style: TextStyle(
            color: isAccent ? _accent : _textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildCheckoutBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: BoxDecoration(
        color: _bg,
        border: const Border(top: BorderSide(color: _divider, width: 1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 24,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: GestureDetector(
        onTap: () {},
        child: Container(
          height: 56,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFE8C97E), Color(0xFFD4A843)],
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: _accent.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'PROCEED TO CHECKOUT',
                style: TextStyle(
                  color: _bg,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '\$${_total.toStringAsFixed(0)}',
                  style: TextStyle(
                    color: _bg,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: _surface,
              shape: BoxShape.circle,
              border: Border.all(color: _divider, width: 1.5),
            ),
            child: const Icon(
              Icons.shopping_bag_outlined,
              color: _textSecondary,
              size: 44,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Your cart is empty',
            style: TextStyle(
              color: _textPrimary,
              fontSize: 20,
              fontFamily: 'Georgia',
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Explore our curated collection',
            style: TextStyle(color: _textSecondary, fontSize: 14),
          ),
          const SizedBox(height: 32),
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFE8C97E), Color(0xFFD4A843)],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Text(
                'SHOP NOW',
                style: TextStyle(
                  color: Color(0xFF0D0D0D),
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }
}
