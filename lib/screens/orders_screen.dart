import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderListScreen extends StatefulWidget {
  const OrderListScreen({super.key});

  @override
  State<OrderListScreen> createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen> {

  String selectedStatus = 'All';

  final List<Map<String, dynamic>> orders = [
    {
      'id': '#ORD-1001',
      'customer': 'Rahim Ahmed',
      'date': '28 Dec 2026',
      'amount': '৳ 12,500',
      'status': 'Completed',
    },
    {
      'id': '#ORD-1002',
      'customer': 'Karim Hossain',
      'date': '27 Dec 2026',
      'amount': '৳ 8,000',
      'status': 'Pending',
    },
    {
      'id': '#ORD-1003',
      'customer': 'Sakib Hasan',
      'date': '26 Dec 2026',
      'amount': '৳ 15,200',
      'status': 'Processing',
    },
    {
      'id': '#ORD-1004',
      'customer': 'Mehedi Hasan',
      'date': '25 Dec 2026',
      'amount': '৳ 5,500',
      'status': 'Cancelled',
    },
  ];

  Color getStatusColor(String status) {
    switch (status) {
      case 'Completed': return Colors.green;
      case 'Pending': return Colors.orange;
      case 'Processing': return Colors.blue;
      case 'Cancelled': return Colors.red;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredOrders = selectedStatus == 'All' ? orders : orders.where((e) => e['status'] == selectedStatus).toList();
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(
        title: Text('Order List',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20.sp)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: EdgeInsets.all(16.r),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search order or customer...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Status Filter
          SizedBox(
            height: 45,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              children: [
                'All',
                'Pending',
                'Processing',
                'Completed',
                'Cancelled',
              ].map((status) {
                final isSelected = selectedStatus == status;

                return Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: ChoiceChip(
                    label: Text(status),
                    selected: isSelected,
                    selectedColor: Colors.blue,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                    onSelected: (_) {
                      setState(() {
                        selectedStatus = status;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: 10.h),
          // Order List
          Expanded(
            child: filteredOrders.isEmpty
                ? const Center(child: Text('No orders found'))
                : ListView.builder(
                    padding: EdgeInsets.all(16.r),
                    itemCount: filteredOrders.length,
                    itemBuilder: (context, index) {
                      final order = filteredOrders[index];
                      final statusColor = getStatusColor(order['status']);
                      return Container(
                        margin: EdgeInsets.only(bottom: 12.h),
                        padding: EdgeInsets.all(16.r),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(order['id'],style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15.sp)),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10.w,vertical: 5.h),
                                  decoration: BoxDecoration(
                                    color: statusColor.withOpacity(0.1),
                                    borderRadius:BorderRadius.circular(20.r),
                                  ),
                                  child: Text(order['status'],style: TextStyle(color: statusColor,fontSize: 11.sp,fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                            Divider(height: 25.h),
                            Row(
                              children: [
                                const CircleAvatar(
                                  backgroundColor: Color(0xffE8F0FE),
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.blue,
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(order['customer'],style: const TextStyle(fontWeight: FontWeight.w600)),
                                      SizedBox(height: 4.h),
                                      Text(order['date'],style: TextStyle(color: Colors.grey,fontSize: 12.sp)),
                                    ],
                                  ),
                                ),

                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      'Total Amount',
                                      style: TextStyle(
                                        fontSize: 11.sp,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    SizedBox(height: 5.h),
                                    Text(
                                      order['amount'],
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(height: 12.h),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton.icon(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.visibility_outlined,
                                  size: 18.r,
                                ),
                                label: const Text('View Details'),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}