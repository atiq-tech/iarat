import 'package:flutter/material.dart';

class MyAccountScreen extends StatelessWidget {
  const MyAccountScreen({super.key});

  static const _green = Color(0xFF16743B);

  static const _reports = <_AccountReport>[
    _AccountReport(
      title: 'Storage Product Ledger',
      subtitle: 'গুদামে রাখা পণ্যের হিসাব দেখুন',
      icon: Icons.inventory_2_outlined,
      tint: Color(0xFFEAF4ED),
      color: Color(0xFF16743B),
      description: 'গুদামে জমা, উত্তোলন এবং বর্তমান পণ্যের হিসাব',
    ),
    _AccountReport(
      title: 'Farmer Payment Report',
      subtitle: 'কৃষকের পেমেন্টের বিবরণ দেখুন',
      icon: Icons.payments_outlined,
      tint: Color(0xFFFFF3E6),
      color: Color(0xFFB96B18),
      description: 'কৃষকের পেমেন্ট, তারিখ এবং লেনদেনের বিবরণ',
    ),
    _AccountReport(
      title: 'Loan Ledger',
      subtitle: 'ঋণ ও পরিশোধের হিসাব দেখুন',
      icon: Icons.account_balance_wallet_outlined,
      tint: Color(0xFFEEF0FF),
      color: Color(0xFF5964B5),
      description: 'ঋণের পরিমাণ, পরিশোধ এবং বকেয়ার হিসাব',
    ),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF5F7F5),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  tooltip: 'পেছনে যান',
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: const Icon(Icons.arrow_back_rounded, color: _green),
                ),
              ),
              const Text(
                'My Account',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: Color(0xFF20332A)),
              ),
              const SizedBox(height: 6),
              const Text(
                'আপনার হিসাব ও আর্থিক রিপোর্ট এক জায়গায়',
                style: TextStyle(fontSize: 13, color: Color(0xFF758078)),
              ),
              const SizedBox(height: 22),
              ..._reports.map((report) => Padding(
                    padding: const EdgeInsets.only(bottom: 11),
                    child: _ReportTile(
                      report: report,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => _ReportDetailScreen(report: report),
                        ),
                      ),
                    ),
                  )),
            ],
          ),
        ),
      );
}

class _AccountReport {
  const _AccountReport({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.tint,
    required this.color,
    required this.description,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color tint;
  final Color color;
  final String description;
}

class _ReportTile extends StatelessWidget {
  const _ReportTile({required this.report, required this.onTap});

  final _AccountReport report;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(17),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(17),
              border: Border.all(color: const Color(0xFFE5EBE6)),
            ),
            child: Row(children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(color: report.tint, borderRadius: BorderRadius.circular(14)),
                child: Icon(report.icon, color: report.color, size: 24),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(report.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF26332D))),
                  const SizedBox(height: 5),
                  Text(report.subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF758078))),
                ]),
              ),
              const SizedBox(width: 6),
              Icon(Icons.chevron_right_rounded, color: report.color, size: 23),
            ]),
          ),
        ),
      );
}

class _ReportDetailScreen extends StatelessWidget {
  const _ReportDetailScreen({required this.report});

  final _AccountReport report;

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF5F7F5),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  tooltip: 'পেছনে যান',
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF16743B)),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [report.color, report.color.withValues(alpha: 0.78)]),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(16)),
                    child: Icon(report.icon, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(report.title, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 5),
                    Text(report.description, style: const TextStyle(color: Colors.white70, fontSize: 12, height: 1.35)),
                  ])),
                ]),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.fromLTRB(18, 24, 18, 24),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE5EBE6))),
                child: Column(children: [
                  Container(
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(color: report.tint, shape: BoxShape.circle),
                    child: Icon(report.icon, color: report.color, size: 29),
                  ),
                  const SizedBox(height: 13),
                  const Text('রিপোর্ট প্রস্তুত', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF26332D))),
                  const SizedBox(height: 6),
                  const Text(
                    'আপনার রেকর্ড এখানে দেখা যাবে।',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Color(0xFF758078), height: 1.4),
                  ),
                ]),
              ),
            ],
          ),
        ),
      );
}
