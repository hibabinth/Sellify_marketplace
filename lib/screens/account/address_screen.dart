import 'package:flutter/material.dart';
import 'package:sellify_app/data/models/product_models.dart';
import 'package:sellify_app/screens/account/payment_screen.dart';

class AddressScreen extends StatefulWidget {
  final List<ProductModel> cartItems;

  const AddressScreen({super.key, required this.cartItems});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Delivery Address')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              maxLines: 3,
              decoration: const InputDecoration(hintText: 'Enter your address'),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentScreen(
                      cartItems: widget.cartItems,
                      address: _controller.text,
                    ),
                  ),
                );
              },
              child: const Text('Proceed to Payment'),
            ),
          ],
        ),
      ),
    );
  }
}
