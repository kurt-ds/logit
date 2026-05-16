import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../models/app_models.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final format = NumberFormat.currency(symbol: '₱');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FA),
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () {}),
        title: const Text('Analytics', style: TextStyle(color: Color(0xFF064E3B), fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.calendar_today_outlined), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('MONTHLY OVERVIEW', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey.shade600)),
            const SizedBox(height: 4),
            const Text('₱2,450.00', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            Row(
              children: [
                const Icon(Icons.trending_up, color: Color(0xFF16C07B), size: 16),
                const SizedBox(width: 4),
                Text('4.2% from last month', style: TextStyle(color: const Color(0xFF16C07B), fontWeight: FontWeight.w500)),
              ],
            ),
            const SizedBox(height: 40),

            // Donut Chart
            SizedBox(
              height: 220,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      sectionsSpace: 0,
                      centerSpaceRadius: 80,
                      startDegreeOffset: -90,
                      sections: [
                        PieChartSectionData(color: const Color(0xFF065F46), value: 45, radius: 25, showTitle: false),
                        PieChartSectionData(color: const Color(0xFF6B7280), value: 35, radius: 25, showTitle: false),
                        PieChartSectionData(color: const Color(0xFF9CA3AF), value: 20, radius: 25, showTitle: false),
                      ],
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Top Spent', style: TextStyle(fontSize: 12, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
                      const Text('Food', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const Text('45%', style: TextStyle(fontSize: 14, color: Color(0xFF065F46), fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            const Text('Categories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),

            // Category Progress List
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: mockCategories.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final cat = mockCategories[index];
                final isOverBudget = cat.amount > cat.budget;
                final progressColor = isOverBudget ? Colors.red : const Color(0xFF16C07B);
                
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Row(
                    children: [
                      CircleAvatar(backgroundColor: cat.bgColor, child: Icon(cat.icon, color: cat.iconColor)),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(cat.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                Text(format.format(cat.amount), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Budget: ${format.format(cat.budget)}', style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                                Text(
                                  isOverBudget ? 'Over budget' : '${(cat.percentUsed * 100).toInt()}% used',
                                  style: TextStyle(color: progressColor, fontWeight: FontWeight.bold, fontSize: 13),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            LinearProgressIndicator(
                              value: cat.percentUsed > 1 ? 1 : cat.percentUsed,
                              backgroundColor: Colors.grey.shade200,
                              color: isOverBudget ? Colors.red.shade700 : (index == 1 ? const Color(0xFF4B5563) : const Color(0xFF9CA3AF)),
                              minHeight: 8,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 24),

            // Insights Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF065F46),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_outline, color: Colors.white),
                  const SizedBox(height: 12),
                  const Text('Saving Insight', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    'You spent 15% less on Food compared to last month. Keep it up to reach your saving goal of ₱5,000 by December!',
                    style: TextStyle(color: Colors.white.withOpacity(0.9), height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
