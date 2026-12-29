
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iarat/screens/account_screen.dart';
import 'package:iarat/screens/market_screen.dart';
import 'package:iarat/screens/orders_screen.dart';
import 'package:iarat/utils/app_icon.dart';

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
                            margin: EdgeInsets.only(top: 30.h),
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: qSItems.length,
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 1.3,
                              ),
                              itemBuilder: (context, index) {
                                return Card(
                                  elevation: 4,
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(10.r),
                                    onTap: () {
                                      // Handle card click
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          height: 40.h,
                                          width: 40.w,
                                          padding: EdgeInsets.all(5.r),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(10.r),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.teal.withOpacity(0.1),
                                                  blurRadius: 6,
                                                  spreadRadius: 0.5,
                                                  offset: const Offset(0, 3),
                                                ),
                                              ],
                                            ),
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(10.r),
                                              child: Image.asset(
                                                "${qSItems[index]["image"]}",
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Text(qSItems[index]['name'] as String,
                                          style: TextStyle(
                                            fontSize: 12.sp,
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
                            margin: EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15.r),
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
                                  padding: EdgeInsets.symmetric(horizontal: 12.w,vertical: 5.h),
                                  decoration: BoxDecoration(
                                    color: Colors.green.shade900,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10.r),
                                      topRight: Radius.circular(10.r),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                       Text(
                                        "Today's Market Price",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 13.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                        
                                      InkWell(
                                        onTap: () {
                                          // View All Action
                                        },
                                        child: Row(
                                          children: [
                                            Text(
                                              'View All',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 13.sp,
                                              ),
                                            ),
                                            SizedBox(width: 5.w),
                                            Icon(
                                              Icons.arrow_forward,
                                              color: Colors.white,
                                              size: 16.r,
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
                            margin: EdgeInsets.symmetric(horizontal: 15.w,vertical: 10.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                 Row(
                                  children: [
                                    Icon(Icons.eco,color: Colors.green,size: 22.r),
                                    SizedBox(width: 8.w),
                                    Text(
                                      'Featured Products',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    SizedBox(width: 20.w),
                                    Container(height: 1.5.h,width: 120.w,color: const Color.fromARGB(255, 182, 180, 180))
                                  ],
                                ),
                                SizedBox(height: 10.h),
                                // Horizontal Product List
                                SizedBox(
                                  height: 125.h,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: products.length,
                                    itemBuilder: (context, index) {
                                      return Card(
                                        elevation: 5,
                                        child: Container(
                                          width: 95.w,
                                          child: InkWell(
                                            onTap: () {
                                              // Product Click Action
                                            },
                                            child: Column(
                                              children: [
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
                                                SizedBox(height: 7.h),
                                                // Product Name
                                                Expanded(
                                                  flex: 2,
                                                  child: Text(
                                                    products[index]['name']!,
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      fontSize: 13.sp,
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
                          padding: EdgeInsets.all(6.r),
                          margin: EdgeInsets.symmetric(horizontal: 10.w),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 217, 243, 217),
                            borderRadius: BorderRadius.circular(12.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 8.r,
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
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                     CircleAvatar(
                                      radius: 20.r,
                                      backgroundColor: Color(0xFFE8F0FE),
                                      child: Icon(
                                        Icons.person,
                                        size: 28.r,
                                        color: Colors.green.shade900,
                                      ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      'My Account',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Divider
                              Container(height: 45.h,width: 1.w,color: Colors.grey.shade600),
                              // Purchase
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                     Text(
                                      'Total Purchase',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(fontSize: 10.sp, color: Colors.grey.shade700,fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(height: 3.h),
                                    Text(
                                      '৳ 25,000',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(height: 45.h,width: 1.w,color: Colors.grey.shade600),
                              // Sales
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text(
                                      'Total Sales',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(fontSize: 10.sp, color: Colors.grey.shade700,fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(height: 3.h),
                                    Text('৳ 18,000',style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                              Container(height: 45.h,width: 1.w,color: Colors.grey.shade600),
                              // Outstanding
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text(
                                      'O/S Balance',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(fontSize: 10.sp, color: Colors.grey.shade700,fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(height: 3.h),
                                    Text('৳ 7,000',style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.bold,color: Colors.red)),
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
                  left: 15.w,
                  right: 170.w,
                  child: Container(
                    height: 30.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: Colors.green.shade900,
                      borderRadius: BorderRadius.circular(100.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10.r,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text('Quick Services',style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold,color: Colors.white)),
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
        height: 70.h,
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
    padding: EdgeInsets.symmetric(horizontal: 8.w,vertical: 2.h),
    child: Row(
      children: [
        Text(emoji,style: TextStyle(fontSize: 25.sp)),
        SizedBox(width: 15.w),
        Expanded(
          child: Text(title,style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600,color: Colors.black87)),
        ),
        Text(price,style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.bold,color: Colors.black87)),
      ],
    ),
  );
}
