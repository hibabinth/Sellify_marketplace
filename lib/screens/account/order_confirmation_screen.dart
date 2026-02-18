// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:sellify_app/core/constants/app_strings.dart';
// import 'package:sellify_app/data/models/product_models.dart';
// import 'package:sellify_app/screens/account/my_order_screen.dart';

// class OrderConfirmationScreen extends StatelessWidget {
//   final List<ProductModel> orderedProducts;
//   final String orderId;
//   final String address;

//   const OrderConfirmationScreen({
//     super.key,
//     required this.orderedProducts,
//     required this.orderId,
//     required this.address,
//   });

//   @override
//   Widget build(BuildContext context) {
//     // Calculate totals
//     final subtotal = orderedProducts.fold<double>(
//       0,
//       (sum, item) => sum + item.price,
//     );
//     const deliveryFee = 20.0;
//     final total = subtotal + deliveryFee;

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // ✅ SUCCESS HEADER
//             Container(
//               color: Colors.white,
//               padding: const EdgeInsets.symmetric(vertical: 40),
//               child: Column(
//                 children: [
//                   // App Name/Logo
//                   const Text(
//                     AppLogo.sellify,
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF6B4E3D),
//                     ),
//                   ),
//                   const SizedBox(height: 30),

//                   // Success Icon
//                   Container(
//                     width: 120,
//                     height: 120,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(color: Colors.grey.shade300, width: 4),
//                     ),
//                     child: const Icon(
//                       Icons.check,
//                       size: 60,
//                       color: Colors.green,
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   // Success Message
//                   const Text(
//                     'Order Confirmed!',
//                     style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 8),
//                   const Text(
//                     'Your order has been placed successfully.',
//                     style: TextStyle(fontSize: 14, color: Colors.grey),
//                   ),
//                 ],
//               ),
//             ),

//             // 📋 ORDER DETAILS
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(16),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   padding: const EdgeInsets.all(20),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Order ID
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           const Text(
//                             'Order ID:',
//                             style: TextStyle(color: Colors.grey, fontSize: 14),
//                           ),
//                           Text(
//                             '#$orderId',
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ],
//                       ),
//                       const Divider(height: 30),

//                       // Product List
//                       ...orderedProducts.map((product) {
//                         return Padding(
//                           padding: const EdgeInsets.only(bottom: 16),
//                           child: Row(
//                             children: [
//                               // Product Image
//                               ClipRRect(
//                                 borderRadius: BorderRadius.circular(8),
//                                 child: Image.network(
//                                   product.imageUrl ?? '',
//                                   width: 60,
//                                   height: 60,
//                                   fit: BoxFit.cover,
//                                   errorBuilder: (_, __, ___) => Container(
//                                     width: 60,
//                                     height: 60,
//                                     color: Colors.grey.shade200,
//                                     child: const Icon(Icons.image),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 12),

//                               // Product Details
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       product.title,
//                                       style: const TextStyle(
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 16,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),

//                               // Price
//                               Text(
//                                 '₹${NumberFormat('#,##,###').format(product.price)} x1',
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       }).toList(),

//                       const Divider(height: 30),

//                       // Price Breakdown
//                       _buildPriceRow('Subtotal', subtotal),
//                       const SizedBox(height: 12),
//                       _buildPriceRow('Delivery Fee', deliveryFee),
//                       const Divider(height: 30),
//                       _buildPriceRow('Total', total, isTotal: true),

//                       const SizedBox(height: 30),

//                       // Thank You Message
//                       const Center(
//                         child: Text(
//                           'Thank you for your purchase!',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       const Center(
//                         child: Text(
//                           'You can track your order status in the Orders section.',
//                           style: TextStyle(fontSize: 12, color: Colors.grey),
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//             // 🔙 BOTTOM NAVIGATION
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: 10,
//                     offset: const Offset(0, -5),
//                   ),
//                 ],
//               ),
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF002F34),
//                   minimumSize: const Size(double.infinity, 50),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 onPressed: () {
//                   // Navigate to My Orders and remove all previous routes
//                   Navigator.of(context).pushAndRemoveUntil(
//                     MaterialPageRoute(builder: (_) => const MyOrdersScreen()),
//                     (route) => false,
//                   );
//                 },
//                 child: const Text(
//                   'View My Orders',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildPriceRow(String label, double amount, {bool isTotal = false}) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: isTotal ? 16 : 14,
//             fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//         Text(
//           '₹${NumberFormat('#,##,###').format(amount)}',
//           style: TextStyle(
//             fontSize: isTotal ? 16 : 14,
//             fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//       ],
//     );
//   }
// }
