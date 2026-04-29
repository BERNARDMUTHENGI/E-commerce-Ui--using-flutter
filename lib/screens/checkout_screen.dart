import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Order Summary', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ...cartProvider.items.values.map((item) {
              return ListTile(
                leading: Image.network(item.product.image, width: 40, height: 40),
                title: Text(item.product.title, maxLines: 1),
                subtitle: Text('Qty: ${item.quantity}'),
                trailing: Text('\$${(item.product.price * item.quantity).toStringAsFixed(2)}'),
              );
            }),
            const Divider(thickness: 2),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('\$${cartProvider.totalPrice.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Payment Method (Demo)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const RadioListTile(value: 'M-Pesa', groupValue: 'M-Pesa', title: Text('M-Pesa'), onChanged: null),
            const RadioListTile(value: 'Card', groupValue: 'Card', title: Text('Credit/Debit Card'), onChanged: null),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.check_circle),
                label: const Text('Place Order'),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                onPressed: () {
                  cartProvider.clearCart();
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Order Placed!'),
                      content: const Text('Thank you for your purchase. A confirmation email has been sent (demo).'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(ctx);
                            Navigator.popUntil(context, ModalRoute.withName('/'));
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}