import 'package:flutter/material.dart';

class DeliveryScreen extends StatelessWidget {
  const DeliveryScreen({super.key});

  static const _green = Color(0xFF16743B);
  static const _deliveries = [
    ('অর্ডার #DL-2048', 'ধান · ১০ মণ', 'আজ, সকাল ১০:৩০', 'পথে আছে', Icons.local_shipping_outlined, Color(0xFFEAF3FF), Color(0xFF3979C6)),
    ('অর্ডার #DL-2041', 'আলু · ২৫ কেজি', 'গতকাল, বিকাল ৪:১৫', 'ডেলিভারি সম্পন্ন', Icons.check_circle_outline_rounded, Color(0xFFEAF5ED), _green),
    ('অর্ডার #DL-2029', 'চাল · ৫০ কেজি', '২৮ ডিসেম্বর, দুপুর ১:০০', 'ডেলিভারি সম্পন্ন', Icons.check_circle_outline_rounded, Color(0xFFEAF5ED), _green),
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
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: const Color(0xFFE5EBE6))),
              child: const Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('আপনার ডেলিভারি', style: TextStyle(color: Color(0xFF65716A), fontSize: 13)),
                  SizedBox(height: 5),
                  Text('সাম্প্রতিক আপডেট', style: TextStyle(color: Color(0xFF26332D), fontSize: 18, fontWeight: FontWeight.w800)),
                ])),
                CircleAvatar(radius: 24, backgroundColor: Color(0xFFEAF4ED), child: Icon(Icons.local_shipping_rounded, color: _green)),
              ]),
            ),
            const SizedBox(height: 18),
            const Text('ডেলিভারি তালিকা', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Color(0xFF26332D))),
            const SizedBox(height: 10),
            ..._deliveries.map((delivery) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE5EBE6))),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(width: 43, height: 43, decoration: BoxDecoration(color: delivery.$6, borderRadius: BorderRadius.circular(13)), child: Icon(delivery.$5, color: delivery.$7, size: 22)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(delivery.$1, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF26332D))),
                      const SizedBox(height: 4),
                      Text(delivery.$2, style: const TextStyle(fontSize: 12, color: Color(0xFF65716A))),
                      const SizedBox(height: 5),
                      Row(children: [const Icon(Icons.schedule_rounded, size: 13, color: Colors.black38), const SizedBox(width: 4), Text(delivery.$3, style: const TextStyle(fontSize: 11, color: Colors.black45))]),
                    ])),
                    const SizedBox(width: 6),
                    Flexible(child: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6), decoration: BoxDecoration(color: delivery.$6, borderRadius: BorderRadius.circular(20)), child: Text(delivery.$4, textAlign: TextAlign.center, style: TextStyle(color: delivery.$7, fontSize: 10, fontWeight: FontWeight.w700)))),
                  ]),
                )),
            const SizedBox(height: 5),
            const Text('এগুলো UI নমুনা; আপনার বাস্তব ডেলিভারি তথ্য API যুক্ত হলে দেখাবে।', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.black45)),
          ],
        )),
      );
}
