import 'package:flutter/material.dart';
import '../models/payment_method.dart';

class PaymentScreen extends StatefulWidget {
  final double total;

  const PaymentScreen({super.key, required this.total});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int selectedIndex = 2; // Mastercard selected by default

  final List<PaymentMethod> methods = [
    PaymentMethod(
      id: 'cash',
      name: 'Cash',
      icon: 'assets/icons/cash.png',
    ),
    PaymentMethod(
      id: 'visa',
      name: 'Visa',
      icon: 'assets/icons/visa.png',
      isCard: true,
    ),
    PaymentMethod(
      id: 'master',
      name: 'Mastercard',
      icon: 'assets/icons/mastercard.png',
      isCard: true,
    ),
    PaymentMethod(
      id: 'paypal',
      name: 'PayPal',
      icon: 'assets/icons/paypal.png',
      isCard: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Payment',
          style: TextStyle(color: Colors.black),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Payment Methods
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(methods.length, (index) {
                final method = methods[index];
                final isSelected = index == selectedIndex;

                return GestureDetector(
                  onTap: () {
                    setState(() => selectedIndex = index);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isSelected
                            ? Colors.orange
                            : Colors.grey.shade300,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      children: [
                        Image.asset(method.icon, height: 24),
                        const SizedBox(height: 6),
                        Text(method.name),
                      ],
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 24),

            /// Card Placeholder
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: const [
                  Text(
                    'No master card added',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'You can add a mastercard and save it for later',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, color: Colors.orange),
              label: const Text(
                'ADD NEW',
                style: TextStyle(color: Colors.orange),
              ),
            ),

            const Spacer(),

            /// Total + Pay Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('TOTAL', style: TextStyle(color: Colors.grey)),
                Text(
                  '\$${widget.total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  // dummy confirmation
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Payment Successful 🎉'),
                    ),
                  );
                },
                child: const Text(
                  'PAY & CONFIRM',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
