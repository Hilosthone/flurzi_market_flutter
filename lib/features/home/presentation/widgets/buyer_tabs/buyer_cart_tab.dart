// import 'package:flutter/material.dart';
// import 'package:flurzi_market/core/constants/app_colors.dart';
// import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';
//
// class BuyerCartTab extends StatefulWidget {
//   const BuyerCartTab({super.key});
//
//   @override
//   State<BuyerCartTab> createState() => _BuyerCartTabState();
// }
//
// class _BuyerCartTabState extends State<BuyerCartTab> {
//   // 🏛️ Active State - Initialized with safe, non-null data
//   final List<Map<String, dynamic>> _cartItems = [
//     {"id": "cart_001", "name": "MacBook Pro M3", "price": 1999.0, "qty": 1, "image": Icons.laptop_mac},
//     {"id": "cart_002", "name": "Mechanical Keyboard", "price": 150.0, "qty": 1, "image": Icons.keyboard},
//     {"id": "cart_003", "name": "4K Studio Monitor", "price": 599.0, "qty": 1, "image": Icons.monitor},
//   ];
//
//   // Logic: Calculated Properties with Null-Coalescing
//   double get _subtotal => _cartItems.fold(0.0, (sum, item) {
//     final price = item['price'] as double? ?? 0.0;
//     final qty = item['qty'] as int? ?? 0;
//     return sum + (price * qty);
//   });
//
//   double get _tax => _subtotal * 0.075;
//   double get _total => _subtotal + _tax;
//
//   void _updateQuantity(int index, int delta) {
//     setState(() {
//       final currentQty = _cartItems[index]['qty'] as int? ?? 1;
//       final newQty = currentQty + delta;
//       if (newQty > 0) {
//         _cartItems[index]['qty'] = newQty;
//       } else {
//         _removeItem(index);
//       }
//     });
//   }
//
//   void _removeItem(int index) {
//     final removedItem = _cartItems[index];
//     setState(() => _cartItems.removeAt(index));
//
//     ScaffoldMessenger.of(context).clearSnackBars();
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         backgroundColor: AppColors.textPrimary,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         content: Text("${removedItem['name'] ?? 'Item'} removed"),
//         action: SnackBarAction(
//           label: "UNDO",
//           textColor: AppColors.primary,
//           onPressed: () => setState(() => _cartItems.insert(index, removedItem)),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // --- 1. HEADER ---
//         Padding(
//           padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
//           child: Row(
//             children: [
//               const Text(
//                 "My Cart",
//                 style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.textPrimary, letterSpacing: -1.2),
//               ),
//               const SizedBox(width: 10),
//               _buildItemCountBadge(),
//               const Spacer(),
//               if (_cartItems.isNotEmpty)
//                 TextButton.icon(
//                   onPressed: () => setState(() => _cartItems.clear()),
//                   icon: const Icon(Icons.delete_outline, size: 16, color: Colors.redAccent),
//                   label: const Text("Clear", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w800)),
//                 ),
//             ],
//           ),
//         ),
//
//         // --- 2. THE DYNAMIC LIST ---
//         Expanded(
//           child: AnimatedSwitcher(
//             duration: const Duration(milliseconds: 400),
//             child: _cartItems.isEmpty ? _buildEmptyState() : _buildCartList(),
//           ),
//         ),
//
//         // --- 3. THE PREMIUM FOOTER ---
//         if (_cartItems.isNotEmpty) _buildCheckoutFooter(),
//       ],
//     );
//   }
//
//   Widget _buildItemCountBadge() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//       decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
//       child: Text(
//         "${_cartItems.length} items",
//         style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 11),
//       ),
//     );
//   }
//
//   Widget _buildCartList() {
//     return ListView.separated(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       physics: const BouncingScrollPhysics(),
//       itemCount: _cartItems.length,
//       separatorBuilder: (_, __) => const SizedBox(height: 16),
//       itemBuilder: (context, index) {
//         final item = _cartItems[index];
//         // SAFETY: Fallback for Key
//         return Dismissible(
//           key: Key(item['id']?.toString() ?? index.toString()),
//           direction: DismissDirection.endToStart,
//           onDismissed: (_) => _removeItem(index),
//           background: _buildDismissibleBackground(),
//           child: _buildCartCard(item, index),
//         );
//       },
//     );
//   }
//
//   Widget _buildDismissibleBackground() {
//     return Container(
//       alignment: Alignment.centerRight,
//       padding: const EdgeInsets.only(right: 25),
//       decoration: BoxDecoration(color: Colors.redAccent.withOpacity(0.1), borderRadius: BorderRadius.circular(24)),
//       child: const Icon(Icons.delete_sweep_rounded, color: Colors.redAccent, size: 28),
//     );
//   }
//
//   Widget _buildCartCard(Map<String, dynamic> item, int index) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(24),
//         border: Border.all(color: AppColors.divider.withOpacity(0.08)),
//         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))],
//       ),
//       child: Row(
//         children: [
//           _buildItemImage(item['image'] as IconData? ?? Icons.shopping_bag_outlined),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   item['name']?.toString() ?? "Product Name", // 🛡️ CRASH GUARD
//                   style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppColors.textPrimary, height: 1.2),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   "\$${(item['price'] as double? ?? 0.0).toStringAsFixed(2)}", // 🛡️ CRASH GUARD
//                   style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 15),
//                 ),
//               ],
//             ),
//           ),
//           _buildQuantitySelector(index, item['qty'] as int? ?? 1),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildItemImage(IconData icon) {
//     return Container(
//       height: 70,
//       width: 70,
//       decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(18)),
//       child: Icon(icon, color: AppColors.primary, size: 28),
//     );
//   }
//
//   Widget _buildQuantitySelector(int index, int qty) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 4),
//       decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(14)),
//       child: Row(
//         children: [
//           _qtyBtn(Icons.remove, () => _updateQuantity(index, -1)),
//           SizedBox(
//             width: 24,
//             child: Center(
//               child: Text(
//                 "$qty",
//                 style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14, color: AppColors.textPrimary),
//               ),
//             ),
//           ),
//           _qtyBtn(Icons.add, () => _updateQuantity(index, 1)),
//         ],
//       ),
//     );
//   }
//
//   Widget _qtyBtn(IconData icon, VoidCallback onTap) {
//     return IconButton(
//       onPressed: onTap,
//       icon: Icon(icon, size: 14, color: AppColors.textPrimary),
//       visualDensity: VisualDensity.compact,
//       splashRadius: 20,
//     );
//   }
//
//   Widget _buildCheckoutFooter() {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(24, 28, 24, 45),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
//         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 30, offset: const Offset(0, -10))],
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           _footerRow("Subtotal", "\$${_subtotal.toStringAsFixed(2)}"),
//           const SizedBox(height: 10),
//           _footerRow("Shipping / VAT", "\$${_tax.toStringAsFixed(2)}"),
//           const Padding(padding: EdgeInsets.symmetric(vertical: 20), child: Divider(height: 1, thickness: 0.5)),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text("Total Payable", style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 4),
//                   Text(
//                     "\$${_total.toStringAsFixed(2)}",
//                     style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.textPrimary, letterSpacing: -0.5),
//                   ),
//                 ],
//               ),
//               SizedBox(width: 160, height: 58, child: FlurziButton(text: "Pay Now", onPressed: () {})),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _footerRow(String label, String value) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(label, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w700, fontSize: 13)),
//         Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14, color: AppColors.textPrimary)),
//       ],
//     );
//   }
//
//   Widget _buildEmptyState() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 40),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(35),
//             decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.06), shape: BoxShape.circle),
//             child: const Icon(Icons.shopping_cart_rounded, size: 60, color: AppColors.primary),
//           ),
//           const SizedBox(height: 32),
//           const Text("Your cart is empty", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22, color: AppColors.textPrimary)),
//           const SizedBox(height: 12),
//           const Text(
//             "Looks like you haven't added any gear yet. Head back to the market to find something elite.",
//             textAlign: TextAlign.center,
//             style: TextStyle(color: Colors.grey, height: 1.5, fontWeight: FontWeight.w500),
//           ),
//           const SizedBox(height: 32),
//           SizedBox(width: 200, child: FlurziButton(text: "Browse Market", onPressed: () {})),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flurzi_market/core/constants/app_colors.dart';
import 'package:flurzi_market/core/common_widgets/flurzi_button.dart';

// 🏛️ 2026 Premium Components
import 'package:flurzi_market/core/common_widgets/flurzi_loader.dart';
import 'package:flurzi_market/core/common_widgets/loading_overlay.dart';

class BuyerCartTab extends StatefulWidget {
  const BuyerCartTab({super.key});

  @override
  State<BuyerCartTab> createState() => _BuyerCartTabState();
}

class _BuyerCartTabState extends State<BuyerCartTab> {
  bool _isProcessing = false;

  // 🏛️ Active State Data
  final List<Map<String, dynamic>> _cartItems = [
    {"id": "cart_001", "name": "MacBook Pro M3", "price": 1999.0, "qty": 1, "image": Icons.laptop_mac},
    {"id": "cart_002", "name": "Mechanical Keyboard", "price": 150.0, "qty": 1, "image": Icons.keyboard},
    {"id": "cart_003", "name": "4K Studio Monitor", "price": 599.0, "qty": 1, "image": Icons.monitor},
  ];

  // Logic: Calculated Properties
  double get _subtotal => _cartItems.fold(0.0, (sum, item) => sum + ((item['price'] as double) * (item['qty'] as int)));
  double get _tax => _subtotal * 0.075; // 7.5% VAT
  double get _total => _subtotal + _tax;

  // 🏛️ PREMIUM CHECKOUT FLOW
  Future<void> _handleCheckout() async {
    setState(() => _isProcessing = true);

    // Simulate elite processing / blockchain verification
    await Future.delayed(const Duration(seconds: 3));

    if (mounted) {
      setState(() {
        _isProcessing = false;
        _cartItems.clear();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Order Secured Successfully!"),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.green.shade800,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  void _updateQuantity(int index, int delta) {
    setState(() {
      final currentQty = _cartItems[index]['qty'] as int;
      final newQty = currentQty + delta;
      if (newQty > 0) {
        _cartItems[index]['qty'] = newQty;
      } else {
        _removeItem(index);
      }
    });
  }

  void _removeItem(int index) {
    final removedItem = _cartItems[index];
    setState(() => _cartItems.removeAt(index));

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.textPrimary,
        behavior: SnackBarBehavior.floating,
        content: Text("${removedItem['name']} removed"),
        action: SnackBarAction(
          label: "UNDO",
          textColor: AppColors.primary,
          onPressed: () => setState(() => _cartItems.insert(index, removedItem)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            // --- 1. HEADER ---
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              child: Row(
                children: [
                  const Text(
                    "My Cart",
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textPrimary,
                        letterSpacing: -1.2
                    ),
                  ),
                  const SizedBox(width: 10),
                  _buildItemCountBadge(),
                  const Spacer(),
                  if (_cartItems.isNotEmpty)
                    TextButton(
                      onPressed: () => setState(() => _cartItems.clear()),
                      child: const Text(
                          "Clear All",
                          style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w800)
                      ),
                    ),
                ],
              ),
            ),

            // --- 2. THE DYNAMIC LIST ---
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: _cartItems.isEmpty ? _buildEmptyState() : _buildCartList(),
              ),
            ),

            // --- 3. THE PREMIUM FOOTER ---
            if (_cartItems.isNotEmpty) _buildCheckoutFooter(),
          ],
        ),

        // 🏛️ 2026 GLASS OVERLAY
        if (_isProcessing)
          const FlurziOverlay(message: "SECURING TRANSACTION"),
      ],
    );
  }

  // --- HELPER WIDGETS ---

  Widget _buildItemCountBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12)
      ),
      child: Text(
        "${_cartItems.length} items",
        style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 11),
      ),
    );
  }

  Widget _buildCartList() {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      physics: const BouncingScrollPhysics(),
      itemCount: _cartItems.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final item = _cartItems[index];
        return Dismissible(
          key: Key(item['id']),
          direction: DismissDirection.endToStart,
          onDismissed: (_) => _removeItem(index),
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 25),
            decoration: BoxDecoration(color: Colors.redAccent.withOpacity(0.1), borderRadius: BorderRadius.circular(24)),
            child: const Icon(Icons.delete_sweep_rounded, color: Colors.redAccent, size: 28),
          ),
          child: _buildCartCard(item, index),
        );
      },
    );
  }

  Widget _buildCartCard(Map<String, dynamic> item, int index) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.divider.withOpacity(0.08)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Row(
        children: [
          Container(
            height: 70, width: 70,
            decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(18)),
            child: Icon(item['image'] as IconData, color: AppColors.primary, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['name'], style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppColors.textPrimary)),
                const SizedBox(height: 6),
                Text("\$${(item['price'] as double).toStringAsFixed(2)}", style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 15)),
              ],
            ),
          ),
          _buildQuantitySelector(index, item['qty'] as int),
        ],
      ),
    );
  }

  Widget _buildQuantitySelector(int index, int qty) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          IconButton(
            onPressed: () => _updateQuantity(index, -1),
            icon: const Icon(Icons.remove, size: 14),
            visualDensity: VisualDensity.compact,
          ),
          Text("$qty", style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
          IconButton(
            onPressed: () => _updateQuantity(index, 1),
            icon: const Icon(Icons.add, size: 14),
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutFooter() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 45),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 40, offset: const Offset(0, -10))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _footerRow("Subtotal", "\$${_subtotal.toStringAsFixed(2)}"),
          const SizedBox(height: 12),
          _footerRow("Shipping & VAT (7.5%)", "\$${_tax.toStringAsFixed(2)}"),
          const Padding(padding: EdgeInsets.symmetric(vertical: 24), child: Divider(height: 1, thickness: 0.5)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Total Payable", style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text("\$${_total.toStringAsFixed(2)}", style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.textPrimary, letterSpacing: -1.0)),
                ],
              ),
              SizedBox(width: 150, height: 58, child: FlurziButton(text: "Secure Pay", onPressed: _handleCheckout)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _footerRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w700, fontSize: 13)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14, color: AppColors.textPrimary)),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      margin: const EdgeInsets.all(30),
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AppColors.divider.withOpacity(0.05)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const FlurziLoader(size: 80),
          const SizedBox(height: 40),
          const Text("Inventory Awaiting", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22)),
          const SizedBox(height: 12),
          const Text(
            "Your cart is currently a blank canvas. Discover elite products in the market.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, height: 1.6),
          ),
          const SizedBox(height: 40),
          SizedBox(width: double.infinity, child: FlurziButton(text: "Explore Market", onPressed: () {})),
        ],
      ),
    );
  }
}