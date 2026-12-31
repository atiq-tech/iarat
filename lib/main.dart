
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iarat/providers/area_provider.dart';
import 'package:iarat/providers/categories_provider.dart';
import 'package:iarat/providers/dashboard_products_provider.dart';
import 'package:iarat/screens/splash_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const IaratApp());
}

class IaratApp extends StatelessWidget {
  const IaratApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider<DashboardProductsProvider>(create: (_) => DashboardProductsProvider()),
          ChangeNotifierProvider<CategoriesProvider>(create: (_) => CategoriesProvider()),
          ChangeNotifierProvider<AreaProvider>(create: (_) => AreaProvider()),          
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'iARAT',
          theme: ThemeData(
            primaryColor: const Color(0xFF16833B),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF16833B),
            ),
          ),
          home: const SplashScreen(),
        ),
      ),
    );
  }
}

















// import 'package:flutter/material.dart';

// void main() => runApp(const IaratApp());
// const green = Color(0xFF276B38);
// const pale = Color(0xFFF3F7F1);

// class Product {
//   final String name;
//   final String price;
//   final IconData icon;
//   const Product(this.name, this.price, this.icon);
// }

// const products = <Product>[
//   Product('Paddy', 'BDT 32/kg', Icons.grass),
//   Product('Maize', 'BDT 36/kg', Icons.eco),
//   Product('Wheat', 'BDT 40/kg', Icons.grass),
//   Product('Rice', 'BDT 48/kg', Icons.rice_bowl),
//   Product('Lentils', 'BDT 110/kg', Icons.circle),
// ];

// class HomeController extends ChangeNotifier {
//   int tab = 0;
//   String language = 'বাংলা';
//   void selectTab(int value) { tab = value; notifyListeners(); }
//   void toggleLanguage() {
//     language = language == 'বাংলা' ? 'English' : 'বাংলা';
//     notifyListeners();
//   }
// }

// class IaratApp extends StatefulWidget {
//   const IaratApp({super.key});
//   @override State<IaratApp> createState() => _IaratAppState();
// }
// class _IaratAppState extends State<IaratApp> {
//   final controller = HomeController();
//   @override void dispose() { controller.dispose(); super.dispose(); }
//   @override Widget build(BuildContext context) => MaterialApp(
//     debugShowCheckedModeBanner: false,
//     title: 'iARAT',
//     theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: green), scaffoldBackgroundColor: Colors.white),
//     home: AnimatedBuilder(animation: controller, builder: (context, _) => Scaffold(
//       body: SafeArea(child: IndexedStack(index: controller.tab, children: [
//         HomePage(controller: controller), const MarketPage(), const OrdersPage(), const AccountPage(),
//       ])),
//       bottomNavigationBar: NavigationBar(
//         selectedIndex: controller.tab,
//         onDestinationSelected: controller.selectTab,
//         destinations: const [
//           NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
//           NavigationDestination(icon: Icon(Icons.show_chart), label: 'Market'),
//           NavigationDestination(icon: Icon(Icons.shopping_bag_outlined), label: 'Orders'),
//           NavigationDestination(icon: Icon(Icons.person_outline), label: 'Account'),
//         ],
//       ),
//     )),
//   );
// }

// class HomePage extends StatelessWidget {
//   final HomeController controller;
//   const HomePage({super.key, required this.controller});
//   @override Widget build(BuildContext context) => CustomScrollView(slivers: [
//     SliverToBoxAdapter(child: Padding(
//       padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
//       child: Row(children: [
//         const Text('iARAT', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: green)),
//         const Spacer(),
//         TextButton(onPressed: controller.toggleLanguage, child: Text(controller.language, style: const TextStyle(color: green, fontWeight: FontWeight.bold))),
//         const Icon(Icons.keyboard_arrow_down, color: green),
//       ]),
//     )),
//     SliverToBoxAdapter(child: Container(
//       height: 132, margin: const EdgeInsets.symmetric(horizontal: 16), padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), gradient: const LinearGradient(colors: [Color(0xFFEAF2E2), Color(0xFFD0E5B9)])),
//       child: const Stack(children: [
//         Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Welcome to iARAT', style: TextStyle(color: Colors.black54)), SizedBox(height: 6), Text('Grow Your\nAgri-Business', style: TextStyle(fontSize: 23, height: 1.1, fontWeight: FontWeight.w800, color: Color(0xFF263B28)))]),
//         Positioned(right: 5, bottom: 0, child: Icon(Icons.agriculture, size: 65, color: green)),
//       ]),
//     )),
//     const SliverToBoxAdapter(child: SectionHeader('Quick Services')),
//     SliverPadding(padding: const EdgeInsets.symmetric(horizontal: 14), sliver: SliverGrid.count(crossAxisCount: 3, childAspectRatio: 1.2, children: const [
//       ServiceTile(Icons.shopping_bag_outlined, 'Buy'), ServiceTile(Icons.sell_outlined, 'Sell'), ServiceTile(Icons.trending_up, 'Market Price'),
//       ServiceTile(Icons.person_outline, 'My Account'), ServiceTile(Icons.local_shipping_outlined, 'Delivery'), ServiceTile(Icons.inventory_2_outlined, 'My Stock'),
//     ])),
//     const SliverToBoxAdapter(child: SectionHeader('Today’s Market Price', action: 'View All  →')),
//     SliverToBoxAdapter(child: Card(color: pale, margin: const EdgeInsets.symmetric(horizontal: 16), child: Column(children: products.take(3).map((p) => ListTile(leading: Icon(p.icon, color: green), title: Text(p.name), trailing: Text(p.price, style: const TextStyle(fontWeight: FontWeight.bold)))).toList()))),
//     const SliverToBoxAdapter(child: SectionHeader('🌿 Featured Products')),
//     SliverToBoxAdapter(child: SizedBox(
//       height: 150,
//       child: Scrollbar(thumbVisibility: true, child: ListView.separated(
//         key: const PageStorageKey<String>('featured-products'),
//         primary: false,
//         scrollDirection: Axis.horizontal,
//         physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
//         padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
//         itemCount: products.length,
//         separatorBuilder: (_, __) => const SizedBox(width: 12),
//         itemBuilder: (context, index) => SizedBox(width: 112, child: Column(children: [
//           Expanded(child: Container(width: double.infinity, decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), color: const Color(0xFFEAF1DA)), child: Icon(products[index].icon, color: green, size: 42))),
//           const SizedBox(height: 7), Text(products[index].name, style: const TextStyle(fontWeight: FontWeight.w600)),
//         ])),
//       )),
//     )),
//     SliverToBoxAdapter(child: Card(color: pale, margin: const EdgeInsets.all(16), child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//       const Text('My Account', style: TextStyle(color: green, fontWeight: FontWeight.bold, fontSize: 17)),
//       const SizedBox(height: 12),
//       const Row(children: [Expanded(child: Stat('Purchase', '--')), Expanded(child: Stat('Sales', '--')), Expanded(child: Stat('Balance', '--'))]),
//     ])))),
//   ]);
// }

// class SectionHeader extends StatelessWidget {
//   final String title; final String? action;
//   const SectionHeader(this.title, {super.key, this.action});
//   @override Widget build(BuildContext context) => Padding(padding: const EdgeInsets.fromLTRB(18, 18, 18, 8), child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11), decoration: BoxDecoration(color: green, borderRadius: BorderRadius.circular(13)), child: Row(children: [Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16))), if (action != null) Text(action!, style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w600))])));
// }
// class ServiceTile extends StatelessWidget {
//   final IconData icon; final String title;
//   const ServiceTile(this.icon, this.title, {super.key});
//   @override Widget build(BuildContext context) => Container(margin: const EdgeInsets.all(4), decoration: BoxDecoration(border: Border.all(color: const Color(0xFFE5EAE2)), borderRadius: BorderRadius.circular(14)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: green, size: 28), const SizedBox(height: 6), Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12))]));
// }
// class Stat extends StatelessWidget {
//   final String title, value;
//   const Stat(this.title, this.value, {super.key});
//   @override Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 12, color: Colors.black54), maxLines: 1, overflow: TextOverflow.ellipsis), const SizedBox(height: 4), Text(value, style: const TextStyle(fontWeight: FontWeight.bold, color: green))]);
// }

// class MarketPage extends StatelessWidget {
//   const MarketPage({super.key});
//   @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
//     const PageTitle('Market', 'Live crop prices and market trends'),
//     Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: pale), child: const Row(children: [Icon(Icons.trending_up, color: green, size: 36), SizedBox(width: 12), Expanded(child: Text('Prices are indicative and may vary by location.', style: TextStyle(color: Colors.black54)))])),
//     const SizedBox(height: 18),
//     ...products.map((p) => Card(color: pale, child: ListTile(leading: CircleAvatar(backgroundColor: Colors.white, child: Icon(p.icon, color: green)), title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: const Text('Updated today'), trailing: Text(p.price, style: const TextStyle(color: green, fontWeight: FontWeight.bold))))),
//   ]);
// }
// class OrdersPage extends StatelessWidget {
//   const OrdersPage({super.key});
//   @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
//     const PageTitle('My Orders', 'Track your buying and selling activity'),
//     Container(padding: const EdgeInsets.all(5), decoration: BoxDecoration(color: pale, borderRadius: BorderRadius.circular(14)), child: const Row(children: [Expanded(child: OrderFilter('All', true)), Expanded(child: OrderFilter('Buying', false)), Expanded(child: OrderFilter('Selling', false))])),
//     const SizedBox(height: 18),
//     Container(padding: const EdgeInsets.symmetric(vertical: 40), decoration: BoxDecoration(color: pale, borderRadius: BorderRadius.circular(20)), child: const Column(children: [CircleAvatar(radius: 34, backgroundColor: Colors.white, child: Icon(Icons.receipt_long_outlined, color: green, size: 32)), SizedBox(height: 14), Text('No orders yet', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), SizedBox(height: 5), Text('Your orders will appear here.', style: TextStyle(color: Colors.black54))])),
//   ]);
// }
// class OrderFilter extends StatelessWidget {
//   final String text; final bool selected;
//   const OrderFilter(this.text, this.selected, {super.key});
//   @override Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(vertical: 12), decoration: BoxDecoration(color: selected ? green : Colors.transparent, borderRadius: BorderRadius.circular(11)), child: Text(text, textAlign: TextAlign.center, style: TextStyle(color: selected ? Colors.white : Colors.black54, fontWeight: FontWeight.w600)));
// }
// class AccountPage extends StatelessWidget {
//   const AccountPage({super.key});
//   @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
//     const PageTitle('My Account', 'Manage your iARAT profile'),
//     Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: pale), child: const Row(children: [CircleAvatar(radius: 30, backgroundColor: green, child: Icon(Icons.person, color: Colors.white, size: 32)), SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Welcome, Farmer', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text('Complete your profile', style: TextStyle(color: Colors.black54))]))])),
//     const SizedBox(height: 18),
//     const AccountTile(Icons.shopping_bag_outlined, 'Total Purchase', '--'), const AccountTile(Icons.sell_outlined, 'Total Sales', '--'), const AccountTile(Icons.account_balance_wallet_outlined, 'Outstanding Balance', '--'),
//     const SizedBox(height: 18), const AccountTile(Icons.location_on_outlined, 'Address', 'Add your location'), const AccountTile(Icons.support_agent, 'Help & Support', 'We are here to help'),
//   ]);
// }
// class PageTitle extends StatelessWidget {
//   final String title, subtitle;
//   const PageTitle(this.title, this.subtitle, {super.key});
//   @override Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 27, color: green)), const SizedBox(height: 4), Text(subtitle, style: const TextStyle(color: Colors.black54))]));
// }
// class AccountTile extends StatelessWidget {
//   final IconData icon; final String title, value;
//   const AccountTile(this.icon, this.title, this.value, {super.key});
//   @override Widget build(BuildContext context) => Card(color: pale, child: ListTile(leading: Icon(icon, color: green), title: Text(title), trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold))));
// }
