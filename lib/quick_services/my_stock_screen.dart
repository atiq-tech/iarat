import 'package:flutter/material.dart';

class MyStockScreen extends StatelessWidget {
  const MyStockScreen({super.key});

  static const _green = Color(0xFF16743B);
  static const _stock = [
    ('ধান', 'মিনিকেট · গ্রেড A', '১২ মণ', 'গুদাম ১', Icons.grass_rounded),
    ('চাল', 'নাজিরশাইল · গ্রেড A', '৮০ কেজি', 'গুদাম ১', Icons.rice_bowl_rounded),
    ('আলু', 'দেশি · গ্রেড B', '৪৫ কেজি', 'গুদাম ২', Icons.eco_rounded),
    ('ভুট্টা', 'শুকনো · গ্রেড A', '৬ মণ', 'গুদাম ২', Icons.grain_rounded),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF5F7F5),
        body: SafeArea(child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                tooltip: 'পেছনে যান',
                onPressed: () => Navigator.of(context).maybePop(),
                icon: const Icon(Icons.arrow_back_rounded, color: _green),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [_green, Color(0xFF258A50)]),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('মোট পণ্য', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  SizedBox(height: 4),
                  Text('৪টি আইটেম', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800)),
                  SizedBox(height: 3),
                  Text('আপনার সংরক্ষিত পণ্যের তালিকা', style: TextStyle(color: Colors.white70, fontSize: 11)),
                ])),
                CircleAvatar(radius: 25, backgroundColor: Colors.white24, child: Icon(Icons.inventory_2_outlined, color: Colors.white, size: 25)),
              ]),
            ),
            const SizedBox(height: 20),
            const Row(children: [
              Expanded(child: Text('স্টকের বিবরণ', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Color(0xFF26332D)))),
              Text('ডেমো তথ্য', style: TextStyle(fontSize: 11, color: Colors.black45)),
            ]),
            const SizedBox(height: 10),
            ..._stock.map((item) => Container(
                  margin: const EdgeInsets.only(bottom: 9),
                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: const Color(0xFFE5EBE6))),
                  child: Row(children: [
                    Container(width: 46, height: 46, decoration: BoxDecoration(color: const Color(0xFFEAF4ED), borderRadius: BorderRadius.circular(13)), child: Icon(item.$5, color: _green)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(item.$1, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Color(0xFF24352C))),
                      const SizedBox(height: 3),
                      Text(item.$2, style: const TextStyle(fontSize: 11, color: Colors.black54)),
                      const SizedBox(height: 3),
                      Row(children: [const Icon(Icons.warehouse_outlined, size: 13, color: Colors.black38), const SizedBox(width: 3), Text(item.$4, style: const TextStyle(fontSize: 10, color: Colors.black45))]),
                    ])),
                    const SizedBox(width: 8),
                    Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text(item.$3, style: const TextStyle(fontWeight: FontWeight.w800, color: _green, fontSize: 14)),
                      const Text('মজুত আছে', style: TextStyle(fontSize: 10, color: Colors.black45)),
                    ]),
                  ]),
                )),
            const SizedBox(height: 6),
            const Text('স্টকের পরিমাণগুলো নমুনা হিসেবে দেখানো হয়েছে।', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.black45)),
          ],
        )),
      );
}
