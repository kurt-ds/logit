import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/app_models.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.currency(symbol: '₱');
    final dateFormatter = DateFormat('MMM d, hh:mm a');

    double totalSpent = mockTransactions.fold(0.0, (sum, item) => sum + item.amount.abs());
    double totalBudget = mockCategories.fold(0.0, (sum, item) => sum + item.budget);
    double remainingBudget = totalBudget - totalSpent;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'LogIt',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF064E3B),
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.notifications_none, color: Color(0xFF4B5563)),
                      onPressed: () {},
                    ),
                    const CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.grey,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                  ],
                )
              ],
            ),
            const SizedBox(height: 32),
            
            // Balance Section
            Text(
              'MAY 2026',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey.shade600, letterSpacing: 1.2),
            ),
            const SizedBox(height: 4),
            Text(
              currencyFormatter.format(totalSpent),
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFD1FAE5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Remaining Budget: ${currencyFormatter.format(remainingBudget)}',
                style: const TextStyle(color: Color(0xFF065F46), fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ),
            const SizedBox(height: 40),

            // Categories Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Categories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                TextButton(
                  onPressed: () {},
                  child: const Text('View All', style: TextStyle(color: Color(0xFF065F46), fontWeight: FontWeight.w600)),
                )
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 160,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: mockCategories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final cat = mockCategories[index];
                  return Container(
                    width: 130,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: cat.bgColor,
                          child: Icon(cat.icon, color: cat.iconColor, size: 20),
                        ),
                        const Spacer(),
                        Text(cat.name, style: TextStyle(color: Colors.grey.shade600, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text(currencyFormatter.format(cat.amount), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 40),

            // Recent Transactions
            const Text('Recent\nTransactions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, height: 1.2)),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: mockTransactions.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Center(child: Text('No recent transactions', style: TextStyle(color: Colors.grey))),
                    )
                  : ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: mockTransactions.length,
                separatorBuilder: (_, __) => const Divider(height: 1, indent: 64),
                itemBuilder: (context, index) {
                  final tx = mockTransactions[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFF3F4F6),
                      child: Icon(tx.icon, color: const Color(0xFF4B5563)),
                    ),
                    title: Text(tx.merchant, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                    subtitle: Text(dateFormatter.format(tx.date), style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
                    trailing: Text(
                      currencyFormatter.format(tx.amount),
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
