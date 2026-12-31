import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iarat/models/dashboard_products_model.dart';
import 'package:iarat/providers/categories_provider.dart';
import 'package:iarat/providers/dashboard_products_provider.dart';
import 'package:iarat/utils/base_url.dart';
import 'package:provider/provider.dart';

class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  static const _green = Color(0xFF16743B);
  static const _ink = Color(0xFF17221D);
  static const _muted = Color(0xFF78827D);
  final _searchController = TextEditingController();
  String _selectedCategoryId = 'all';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<CategoriesProvider>().getCategories();
      context.read<DashboardProductsProvider>().getAllMarketPrices();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categoryItems = context.watch<CategoriesProvider>().categoryItems;
    final categories = [
      const _MarketCategory(id: 'all', name: 'All'),
      ...categoryItems.map((category) => _MarketCategory(
            id: category.productCategorySlNo?.toString() ?? '',
            name: category.productCategoryName?.toString() ?? '',
          )),
    ].where((category) => category.id == 'all' || category.name.trim().isNotEmpty).toList();
    if (!categories.any((category) => category.id == _selectedCategoryId)) {
      _selectedCategoryId = 'all';
    }

    final dashboardProvider = context.watch<DashboardProductsProvider>();
    final products = dashboardProvider
        .allMarketPrices
        .map(_Commodity.new)
        .toList();
    final query = _searchController.text.trim().toLowerCase();
    final visibleCommodities = products.where((item) {
      final matchesCategory = _selectedCategoryId == 'all' ||
          item.categoryId == _selectedCategoryId;
      final matchesSearch = query.isEmpty || item.name.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F8),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                slivers: [
                  SliverToBoxAdapter(child: _buildHeader()),
                  SliverToBoxAdapter(child: _buildSearch()),
                  SliverToBoxAdapter(child: _buildCategoryTabs(categories)),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 24.h),
                    sliver: visibleCommodities.isEmpty
                        ? SliverToBoxAdapter(
                            child: dashboardProvider.isLoadingAllMarketPrices
                                ? Padding(
                                    padding: EdgeInsets.only(top: 50.h),
                                    child: const Center(
                                      child: CircularProgressIndicator(color: _green),
                                    ),
                                  )
                                : const _EmptyResults(),
                          )
                        : SliverList.separated(
                            itemCount: visibleCommodities.length,
                            separatorBuilder: (_, __) => SizedBox(height: 9.h),
                            itemBuilder: (context, index) => _CommodityCard(
                              commodity: visibleCommodities[index],
                              onTap: () => _openCommodity(visibleCommodities[index]),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() => Padding(
        padding: EdgeInsets.fromLTRB(20.w, 8.h, 16.w, 0.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                 Text(
                  'iARAT',
                  style: TextStyle(
                    color: _green,
                    fontSize: 27.sp,
                    height: 1.15,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.5.w,
                  ),
                ),
                const Spacer(),
                Material(
                  color: Colors.white,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('You’re all caught up.')),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(9.r),
                      child: Icon(Icons.notifications_none_rounded, size: 21.r, color: _ink),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 3.h),
            Text(
              'Market',
              style: TextStyle(color: _ink, fontSize: 30.sp, height: 1.1.h, fontWeight: FontWeight.w800, letterSpacing: -0.8.w),
            ),
            SizedBox(height: 6.h),
            Row(
              children: [
                Icon(Icons.location_on_outlined, color: _green, size: 16.r),
                SizedBox(width: 4.w),
                Text('iARAT Warehouse · verified stock', style: TextStyle(color: _muted, fontSize: 13.sp, fontWeight: FontWeight.w500)),
              ],
            ),
            SizedBox(height: 14.h),
          ],
        ),
      );

  Widget _buildSearch() => Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SizedBox(
          height: 42.h,
          child: TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              hintText: 'Search commodity',
              hintStyle: const TextStyle(color: _muted, fontSize: 14),
              prefixIcon: const Icon(Icons.search_rounded, size: 20, color: _muted),
              filled: true,
              fillColor: const Color(0xFFE9EBEF),
              contentPadding: EdgeInsets.zero,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: _green, width: 1)),
            ),
          ),
        ),
      );

  Widget _buildCategoryTabs(List<_MarketCategory> categories) => Container(
        height: 42,
        margin: const EdgeInsets.fromLTRB(16, 11, 16, 0),
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(color: const Color(0xFFE9EBEF), borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: List.generate(categories.length, (index) {
            final category = categories[index];
            final selected = category.id == _selectedCategoryId;
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _selectedCategoryId = category.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(9),
                    boxShadow: selected ? const [BoxShadow(color: Color(0x18000000), blurRadius: 3, offset: Offset(0, 1))] : null,
                  ),
                  child: Text(category.name, style: TextStyle(color: _ink, fontSize: 12, fontWeight: selected ? FontWeight.w700 : FontWeight.w500)),
                ),
              ),
            );
          }),
        ),
      );

  void _openCommodity(_Commodity item) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CommodityDetailScreen(commodity: item),
      ),
    );
  }
}

class _Commodity {
  const _Commodity(this.product);
  final FeaturedProduct product;
  String get name => product.productName?.toString() ?? '';
  String get bags => product.currentStock?.toString() ?? '0';
  String get price => product.productSellingPrice?.toString() ?? '—';
  String get currency => product.currency?.toString() ?? '';
  String get quality => [product.brandName, product.unitName]
      .where((value) => value != null && value.toString().trim().isNotEmpty)
      .map((value) => value.toString())
      .join(' · ');
  String get image => product.imageUrl?.toString() ?? '';
  String get categoryId => product.productCategoryId?.toString() ?? '';
  String get category => product.productCategoryName?.toString() ?? '';
}

class _MarketCategory {
  const _MarketCategory({required this.id, required this.name});
  final String id;
  final String name;
}

class CommodityDetailScreen extends StatefulWidget {
  const CommodityDetailScreen({super.key, required this.commodity});

  final _Commodity commodity;

  @override
  State<CommodityDetailScreen> createState() => _CommodityDetailScreenState();
}

class _CommodityDetailScreenState extends State<CommodityDetailScreen> {
  static const _green = Color(0xFF11743E);
  static const _ink = Color(0xFF17221D);
  static const _muted = Color(0xFF78827D);
  int _quantity = 10;

  int get _availableBags =>
      int.tryParse(widget.commodity.bags.replaceAll(',', '')) ?? 0;

  String get _moisture {
    final match = RegExp(r'Moisture\s+([\d.]+%)', caseSensitive: false)
        .firstMatch(widget.commodity.quality);
    return match?.group(1) ?? 'Checked';
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.commodity;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.31,
                width: double.infinity,
                child: Image.network(
                  "$imgUrl${item.image}",
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const ColoredBox(
                    color: Color(0xFFE9EBEF),
                    child: Center(child: Icon(Icons.image_not_supported_outlined)),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name, style: const TextStyle(color: _ink, fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: -0.6)),
                      const SizedBox(height: 4),
                      Text(
                        [item.category, item.quality, 'iARAT verified']
                            .where((value) => value.isNotEmpty)
                            .join(' · '),
                        style: const TextStyle(color: _muted, fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 16),
                      Row(children: [
                        Expanded(child: _DetailFact(icon: Icons.water_drop_outlined, label: 'Moisture', value: _moisture)),
                        const SizedBox(width: 10),
                        const Expanded(child: _DetailFact(icon: Icons.verified_user_outlined, label: 'Quality', value: 'Checked')),
                      ]),
                      const SizedBox(height: 10),
                      Row(children: [
                        const Expanded(child: _DetailFact(icon: Icons.warehouse_outlined, label: 'Warehouse', value: 'iARAT')),
                        const SizedBox(width: 10),
                        Expanded(child: _DetailFact(icon: Icons.inventory_2_outlined, label: 'Available', value: '${item.bags} bags')),
                      ]),
                      const SizedBox(height: 18),
                      Row(children: [
                        const Expanded(child: Text('Quantity', style: TextStyle(color: _ink, fontSize: 16, fontWeight: FontWeight.w700))),
                        Text('${_quantity * 50} kg bags', style: const TextStyle(color: _muted, fontSize: 13, fontWeight: FontWeight.w500)),
                      ]),
                      const SizedBox(height: 8),
                      Container(
                        height: 54,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(color: const Color(0xFFF0F2F5), borderRadius: BorderRadius.circular(15)),
                        child: Row(children: [
                          _QuantityButton(icon: Icons.remove, onTap: () => setState(() => _quantity = (_quantity - 1).clamp(1, _availableBags).toInt())),
                          Expanded(child: Center(child: Text('$_quantity', style: const TextStyle(color: _ink, fontSize: 27, fontWeight: FontWeight.w800)))),
                          const Text('bags', style: TextStyle(color: _muted, fontSize: 14, fontWeight: FontWeight.w600)),
                          const SizedBox(width: 8),
                          _QuantityButton(icon: Icons.add, onTap: () => setState(() => _quantity = (_quantity + 1).clamp(1, _availableBags).toInt())),
                        ]),
                      ),
                      const SizedBox(height: 9),
                      Row(
                        children: [10, 25, 50, 100].map((value) => Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(right: value == 100 ? 0 : 8),
                            child: _PresetButton(value: value, selected: _quantity == value, onTap: () => setState(() => _quantity = value.clamp(1, _availableBags).toInt())),
                          ),
                        )).toList(),
                      ),
                      const Padding(padding: EdgeInsets.symmetric(vertical: 14), child: Divider(height: 1, color: Color(0xFFE5E9E7))),
                      Row(children: [
                        const Expanded(child: Text('Total weight', style: TextStyle(color: _muted, fontSize: 14, fontWeight: FontWeight.w500))),
                        Text('${_quantity * 50} kg', style: const TextStyle(color: _ink, fontSize: 18, fontWeight: FontWeight.w800)),
                      ]),
                      const SizedBox(height: 10),
                      const Row(children: [
                        Icon(Icons.lock_outline_rounded, size: 14, color: _muted),
                        SizedBox(width: 5),
                        Expanded(child: Text('Stored in your name at the iARAT Warehouse', style: TextStyle(color: _muted, fontSize: 12, fontWeight: FontWeight.w500))),
                      ]),
                    ],
                  ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: MediaQuery.paddingOf(context).top + 10,
            left: 16,
            right: 16,
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              _RoundAction(icon: Icons.arrow_back_ios_new_rounded, onTap: () => Navigator.of(context).pop()),
              _RoundAction(icon: Icons.share_outlined, onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Share link is ready.')))),
            ]),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
          decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFE8ECE9)))),
          child: SizedBox(
            height: 52,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: _green, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              onPressed: () => _confirmPurchase(item),
              icon: const Icon(Icons.shopping_cart_outlined, size: 19),
              label: const Text('Buy now', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ),
      ),
    );
  }

  void _confirmPurchase(_Commodity item) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => _PurchaseConfirmationSheet(
        commodity: item,
        quantity: _quantity,
        onConfirm: () {
          Navigator.of(sheetContext).pop();
          Future<void>.delayed(const Duration(milliseconds: 250), () {
            if (mounted) {
              _showPurchaseSuccess(item);
            }
          });
        },
      ),
    );
  }

  void _showPurchaseSuccess(_Commodity item) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _PurchaseSuccessSheet(
        commodity: item,
        quantity: _quantity,
      ),
    );
  }
}

class _PurchaseConfirmationSheet extends StatelessWidget {
  const _PurchaseConfirmationSheet({
    required this.commodity,
    required this.quantity,
    required this.onConfirm,
  });

  final _Commodity commodity;
  final int quantity;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) => FractionallySizedBox(
        heightFactor: 0.66,
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 34,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFC6CBC8),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Confirm purchase',
                style: TextStyle(
                  color: Color(0xFF17221D),
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'ক্রয় নিশ্চিত করুন',
                style: TextStyle(
                  color: Color(0xFF78827D),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F2F5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _PurchaseSummaryRow(
                      label: 'Commodity',
                      value: '${commodity.name} · Grade A',
                    ),
                    _PurchaseSummaryRow(
                      label: 'Quantity',
                      value:
                          '$quantity bags · ${_formatNumber(quantity * 50)} kg',
                    ),
                    const _PurchaseSummaryRow(
                      label: 'Warehouse',
                      value: 'iARAT Warehouse',
                    ),
                    const _PurchaseSummaryRow(
                      label: 'Storage',
                      value: 'Bay B-12',
                    ),
                    const _PurchaseSummaryRow(
                      label: 'Ownership',
                      value: 'In your name',
                      showDivider: false,
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  onPressed: onConfirm,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF11743E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.lock_outline_rounded, size: 18),
                  label: const Text(
                    'Confirm purchase',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      );

  String _formatNumber(int number) => number.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => ',',
      );
}

class _PurchaseSummaryRow extends StatelessWidget {
  const _PurchaseSummaryRow({
    required this.label,
    required this.value,
    this.showDivider = true,
  });

  final String label;
  final String value;
  final bool showDivider;

  @override
  Widget build(BuildContext context) => Container(
        constraints: const BoxConstraints(minHeight: 42),
        decoration: BoxDecoration(
          border: showDivider
              ? const Border(bottom: BorderSide(color: Color(0xFFDDE1E5)))
              : null,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF78827D),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Flexible(
              child: Text(
                value,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  color: Color(0xFF17221D),
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      );
}

class _PurchaseSuccessSheet extends StatelessWidget {
  const _PurchaseSuccessSheet({
    required this.commodity,
    required this.quantity,
  });

  final _Commodity commodity;
  final int quantity;

  @override
  Widget build(BuildContext context) => FractionallySizedBox(
        heightFactor: 0.63,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 30),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              Container(
                width: 34,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFC6CBC8),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 56),
              Container(
                width: 82,
                height: 82,
                decoration: const BoxDecoration(
                  color: Color(0xFF35C66A),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: 54,
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Purchase confirmed',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF17221D),
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${commodity.name} · $quantity bags · ${_formatPurchaseWeight(quantity * 50)} kg',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF78827D),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'ক্রয় সম্পন্ন হয়েছে',
                style: TextStyle(
                  color: Color(0xFF11743E),
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      );
}

String _formatPurchaseWeight(int weight) => weight.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => ',',
    );

class _DetailFact extends StatelessWidget {
  const _DetailFact({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Container(
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(color: const Color(0xFFF0F2F5), borderRadius: BorderRadius.circular(14)),
        child: Row(children: [
          Icon(icon, color: const Color(0xFF197748), size: 20),
          const SizedBox(width: 9),
          Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: const TextStyle(color: _CommodityDetailScreenState._muted, fontSize: 11, height: 1.1)),
            const SizedBox(height: 2),
            Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: _CommodityDetailScreenState._ink, fontSize: 14, fontWeight: FontWeight.w700, height: 1.1)),
          ])),
        ]),
      );
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.white,
        shape: const CircleBorder(),
        child: InkWell(customBorder: const CircleBorder(), onTap: onTap, child: SizedBox(width: 38, height: 38, child: Icon(icon, size: 20, color: const Color(0xFF29352E)))),
      );
}

class _PresetButton extends StatelessWidget {
  const _PresetButton({required this.value, required this.selected, required this.onTap});

  final int value;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 38,
        child: OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            backgroundColor: selected ? const Color(0xFF11743E) : Colors.white,
            foregroundColor: selected ? Colors.white : const Color(0xFF17221D),
            side: BorderSide(color: selected ? const Color(0xFF11743E) : const Color(0xFFE5E9E7)),
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
          ),
          child: Text('$value', style: const TextStyle(fontWeight: FontWeight.w700)),
        ),
      );
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.white.withOpacity(0.93),
        shape: const CircleBorder(),
        child: InkWell(customBorder: const CircleBorder(), onTap: onTap, child: SizedBox(width: 40, height: 40, child: Icon(icon, size: 19, color: const Color(0xFF202923)))),
      );
}

class _CommodityCard extends StatelessWidget {
  const _CommodityCard({required this.commodity, required this.onTap});

  final _Commodity commodity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(17.r),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(17.r),
      child: SizedBox(
        height: 60.h,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(11.r),
                child: Image.network(
                  "$imgUrl${commodity.image}",
                  width: 60.w,
                  height: 55.h,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const ColoredBox(
                    color: Color(0xFFE9EBEF),
                    child: Center(child: Icon(Icons.image_not_supported_outlined, size: 20)),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(children: [
                        TextSpan(text: '${commodity.name}  ', style: TextStyle(color: Color(0xFF16211D), fontSize: 12.sp, fontWeight: FontWeight.w700)),
                        TextSpan(text: commodity.category, style: TextStyle(color: Color(0xFF56635C), fontSize: 12.sp, fontWeight: FontWeight.w500)),
                      ]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 5.h),
                    Row(children: [
                      Icon(Icons.verified_outlined, color: Color(0xFF278253), size: 14.r),
                      SizedBox(width: 4.w),
                      Expanded(child: Text(commodity.quality, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF718078), fontSize: 11.5, fontWeight: FontWeight.w500))),
                    ]),
                  ],
                ),
              ),
              SizedBox(width: 7.w),
              SizedBox(
                width: 70.w,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${commodity.currency} ${commodity.price}'.trim(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Color(0xFF16211D), fontSize: 12.sp, fontWeight: FontWeight.w800, height: 1.1.h),
                    ),
                    Text('${commodity.bags} in stock', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Color(0xFF929B96), fontSize: 10.sp, fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: Color(0xFFB8C0BC), size: 20.r),
            ],
          ),
        ),
      ),
    ),
  );
}

class _EmptyResults extends StatelessWidget {
  const _EmptyResults();
  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(top: 50.h),
        child: Column(children: [
          Icon(Icons.search_off_rounded, size: 38.r, color: Color(0xFF9AA49E)),
          SizedBox(height: 10.h),
          Text('No commodities found', style: TextStyle(color: Color(0xFF65716A), fontWeight: FontWeight.w600)),
        ]),
      );
}
