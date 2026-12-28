
import 'package:flutter/material.dart';
import 'package:iarat/screens/account_screen.dart';
import 'package:iarat/screens/market_screen.dart';
import 'package:iarat/screens/orders_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

final List<Map<String, String>> products = [
  {
    'name': 'Rice',
    'image': 'images/rice.jpg',
  },
  {
    'name': 'Maize',
    'image': 'images/maize.jpg',
  },
  {
    'name': 'Wheat',
    'image': 'images/wheat.jpg',
  },
  {
    'name': 'Lentils',
    'image': 'images/lentils.jpg',
  },
  {
    'name': 'Potato',
    'image': 'images/potato.jpg',
  },
  {
    'name': 'Onion',
    'image': 'images/onion.jpg',
  },
  
];
int selectedTab = 0;

void selectTab(int index) {
  setState(() {
    selectedTab = index;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedTab,
        children: [
          SafeArea(
            child: LayoutBuilder(
          builder: (context, constraints) {
            final topHeight = constraints.maxHeight * 2 / 12;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                Column(
                  children: [
                    // Top Background Image
                    Expanded(
                      flex: 2,
                      child: Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('images/iaratbn.png'),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                    ),

                    // Bottom Content
                    Expanded(
                      flex: 10,
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                          Container(
                            margin: const EdgeInsets.only(top: 30),
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: 6,
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 1.3,
                              ),
                              itemBuilder: (context, index) {
                                final items = [
                                  {'title': 'Buy', 'icon': Icons.dashboard},
                                  {'title': 'Sell', 'icon': Icons.inventory_2},
                                  {'title': 'Market Price', 'icon': Icons.shopping_cart},
                                  {'title': 'My Account', 'icon': Icons.people},
                                  {'title': 'Delivery', 'icon': Icons.bar_chart},
                                  {'title': 'My Stock', 'icon': Icons.settings},
                                ];
                                return Card(
                                  elevation: 4,
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(10),
                                    onTap: () {
                                      // Handle card click
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(items[index]['icon'] as IconData,
                                          size: 35,
                                          color: Colors.green.shade900,
                                        ),
                                        const SizedBox(height: 10),
                                        Text(
                                          items[index]['title'] as String,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 8,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                // Header
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.green.shade900,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      topRight: Radius.circular(10),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        "Today's Market Price",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                        
                                      InkWell(
                                        onTap: () {
                                          // View All Action
                                        },
                                        child: const Row(
                                          children: [
                                            Text(
                                              'View All',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 13,
                                              ),
                                            ),
                                            SizedBox(width: 5),
                                            Icon(
                                              Icons.arrow_forward,
                                              color: Colors.white,
                                              size: 16,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Market Price Items
                                _marketPriceItem('🌾','Paddy','BDT 32/kg'),
                                _marketPriceItem('🌽','Maize','BDT 36/kg'),
                                _marketPriceItem('🌾','Wheat','BDT 40/kg'),
                              ],
                            ),
                          ),
                        
                        
                          Container(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Section Title
                                 Row(
                                  children: [
                                    Icon(
                                      Icons.eco,
                                      color: Colors.green,
                                      size: 22,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Featured Products',
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    SizedBox(width: 20),
                                    Container(height: 2,width: 120,color: const Color.fromARGB(255, 182, 180, 180))
                                  ],
                                ),
                        
                                const SizedBox(height: 15),
                        
                                // Horizontal Product List
                                SizedBox(
                                  height: 125,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: products.length,
                                    itemBuilder: (context, index) {
                        
                                      return Card(
                                        elevation: 5,
                                        child: Container(
                                          width: 95,
                                          //margin: const EdgeInsets.only(right: 10),
                                          child: InkWell(
                                            onTap: () {
                                              // Product Click Action
                                            },
                                            child: Column(
                                              children: [
                                        
                                                // Product Image
                                                Expanded(
                                                  flex: 6,
                                                  child: ClipRRect(
                                                    borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10)),
                                                    child: Image.asset(
                                                      products[index]['image']!,
                                                      width: double.infinity,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                        
                                                const SizedBox(height: 7),
                                        
                                                // Product Name
                                                Expanded(
                                                  flex: 2,
                                                  child: Text(
                                                    products[index]['name']!,
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      fontWeight: FontWeight.w600,
                                                      color: Colors.black87,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                          padding: const EdgeInsets.all(6),
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 217, 243, 217),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              // Profile Section
                              Expanded(
                                flex: 1,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                     CircleAvatar(
                                      radius: 25,
                                      backgroundColor: Color(0xFFE8F0FE),
                                      child: Icon(
                                        Icons.person,
                                        size: 28,
                                        color: Colors.green.shade900,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    const Text(
                                      'My Account',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Divider
                              Container(
                                height: 75,
                                width: 1,
                                color: Colors.grey.shade600,
                              ),

                              // Purchase
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                     Text(
                                      'Total Purchase',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(fontSize: 11, color: Colors.grey.shade700,fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      '৳ 25,000',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                height: 75,
                                width: 1,
                                color: Colors.grey.shade600,
                              ),

                              // Sales
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text(
                                      'Total Sales',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(fontSize: 11, color: Colors.grey.shade700,fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      '৳ 18,000',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                height: 75,
                                width: 1,
                                color: Colors.grey.shade600,
                              ),

                              // Outstanding
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text(
                                      'Outstanding Balance',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(fontSize: 11, color: Colors.grey.shade700,fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      '৳ 7,000',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Overlapping Container
                Positioned(
                  top: topHeight - 10,
                  left: 20,
                  right: 150,
                  child: Container(
                    height: 35,
                    width: 100,
                    decoration: BoxDecoration(
                      color: Colors.green.shade900,
                      borderRadius: BorderRadius.circular(100),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        'Quick Services',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
            ),
          ),
          const MarketScreen(),
          const OrderListScreen(),
          const AccountScreen(),
        ],
      ),
      
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        elevation: 3,
        height: 70,

        selectedIndex: selectedTab,

        onDestinationSelected: selectTab,

        indicatorColor: Colors.green.shade100,

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.show_chart),
            selectedIcon: Icon(Icons.show_chart),
            label: 'Market',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Orders',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Account',
          ),
        ],
      ),

    );
  }
}

// Market Price Item Widget
Widget _marketPriceItem(
  String emoji,
  String title,
  String price,
) {
  return Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: 8,
      vertical: 2,
    ),
    child: Row(
      children: [
        Text(emoji,style: const TextStyle(fontSize: 25)),
        const SizedBox(width: 15),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),

        Text(
          price,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    ),
  );
}
