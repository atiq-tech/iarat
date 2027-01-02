import 'package:flutter/material.dart';

class BuyScreen extends StatefulWidget {
  const BuyScreen({super.key});

  @override
  State<BuyScreen> createState() => _BuyScreenState();
}

class _BuyScreenState extends State<BuyScreen> {
  static const _green = Color(0xFF16743B);
  final _searchController = TextEditingController();
  String _query = '';

  final _products = const [
    ('ধান', 'মিনিকেট', '৳ 1,450', 'প্রতি মণ', Icons.grass_rounded),
    ('চাল', 'নাজিরশাইল', '৳ 68', 'প্রতি কেজি', Icons.rice_bowl_rounded),
    ('আলু', 'দেশি', '৳ 32', 'প্রতি কেজি', Icons.eco_rounded),
    ('পেঁয়াজ', 'দেশি', '৳ 75', 'প্রতি কেজি', Icons.spa_rounded),
    ('ভুট্টা', 'শুকনো', '৳ 1,180', 'প্রতি মণ', Icons.grain_rounded),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = _products
        .where((item) => '${item.$1} ${item.$2}'.contains(_query))
        .toList();
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F5),
      body: SafeArea(child: Column(children: [
        Align(
          alignment: Alignment.centerLeft,
          child: IconButton(
            tooltip: 'পেছনে যান',
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_back_rounded, color: _green),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(18, 17, 18, 20),
          decoration: const BoxDecoration(
            color: _green,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('আপনার প্রয়োজনীয় পণ্য খুঁজুন', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value.trim()),
              decoration: InputDecoration(
                hintText: 'পণ্যের নাম লিখুন',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
              ),
            ),
          ]),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(18, 18, 18, 10),
          child: Row(children: [
            Expanded(child: Text('বাজারের পণ্য', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Color(0xFF26332D)))),
            Text('ডেমো তালিকা', style: TextStyle(fontSize: 11, color: Colors.black45)),
          ]),
        ),
        Expanded(
          child: products.isEmpty
              ? const Center(child: Text('কোনো পণ্য পাওয়া যায়নি'))
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 18),
                  itemCount: products.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 9),
                  itemBuilder: (context, index) {
                    final item = products[index];
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: const Color(0xFFE5EBE6))),
                      child: Row(children: [
                        Container(width: 46, height: 46, decoration: BoxDecoration(color: const Color(0xFFEAF4ED), borderRadius: BorderRadius.circular(13)), child: Icon(item.$5, color: _green)),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(item.$1, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Color(0xFF24352C))),
                          const SizedBox(height: 3),
                          Text(item.$2, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                        ])),
                        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                          Text(item.$3, style: const TextStyle(fontWeight: FontWeight.w800, color: _green)),
                          Text(item.$4, style: const TextStyle(fontSize: 10, color: Colors.black45)),
                        ]),
                        const SizedBox(width: 5),
                        IconButton(
                          tooltip: 'বিস্তারিত',
                          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${item.$1} — অর্ডার সুবিধা শীঘ্রই আসছে'))),
                          icon: const Icon(Icons.chevron_right_rounded, color: _green),
                        ),
                      ]),
                    );
                  },
                ),
        ),
      ])),
    );
  }
}
