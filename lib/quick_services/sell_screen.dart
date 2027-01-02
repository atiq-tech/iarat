import 'package:flutter/material.dart';

class SellScreen extends StatelessWidget {
  const SellScreen({super.key});

  static const _green = Color(0xFF16743B);
  static const _items = [
    ('ধান', 'মিনিকেট', '৳ 1,420', Icons.grass_rounded),
    ('চাল', 'নাজিরশাইল', '৳ 66', Icons.rice_bowl_rounded),
    ('আলু', 'দেশি', '৳ 30', Icons.eco_rounded),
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
                CircleAvatar(backgroundColor: Colors.white24, child: Icon(Icons.storefront_rounded, color: Colors.white)),
                SizedBox(width: 13),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('আপনার পণ্য বিক্রি করুন', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                  SizedBox(height: 4),
                  Text('বাজারদর দেখে বিক্রির প্রস্তুতি নিন', style: TextStyle(color: Colors.white70, fontSize: 12)),
                ])),
              ]),
            ),
            const SizedBox(height: 21),
            const Row(children: [
              Expanded(child: Text('আজকের দর', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Color(0xFF26332D)))),
              Text('ডেমো তালিকা', style: TextStyle(fontSize: 11, color: Colors.black45)),
            ]),
            const SizedBox(height: 10),
            ..._items.map((item) => Container(
                  margin: const EdgeInsets.only(bottom: 9),
                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: const Color(0xFFE5EBE6))),
                  child: Row(children: [
                    Container(width: 46, height: 46, decoration: BoxDecoration(color: const Color(0xFFEAF4ED), borderRadius: BorderRadius.circular(13)), child: Icon(item.$4, color: _green)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(item.$1, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Color(0xFF24352C))),
                      const SizedBox(height: 3),
                      Text(item.$2, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                    ])),
                    Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text(item.$3, style: const TextStyle(fontWeight: FontWeight.w800, color: _green)),
                      const Text('আনুমানিক দর', style: TextStyle(fontSize: 10, color: Colors.black45)),
                    ]),
                  ]),
                )),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE5EBE6))),
              child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.info_outline_rounded, color: _green),
                SizedBox(width: 11),
                Expanded(child: Text('পণ্য বিক্রির আবেদন ও লেনদেনের সুবিধা শীঘ্রই চালু হবে। উপরের দরগুলো নমুনা হিসেবে দেখানো হয়েছে।', style: TextStyle(color: Color(0xFF65716A), height: 1.45, fontSize: 13))),
              ]),
            ),
          ],
        )),
      );
}
