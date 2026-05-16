import 'package:flutter/material.dart';

class CategoryData {
  final String name;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  double amount;
  final double budget;

  CategoryData({
    required this.name,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.amount,
    required this.budget,
  });

  double get percentUsed => amount / budget;
}

class Transaction {
  final String merchant;
  final DateTime date;
  final double amount;
  final IconData icon;

  Transaction({
    required this.merchant,
    required this.date,
    required this.amount,
    required this.icon,
  });
}

// Dummy Data
final List<CategoryData> mockCategories = [
  CategoryData(
    name: 'Food',
    icon: Icons.restaurant,
    iconColor: const Color(0xFFE88B4A),
    bgColor: const Color(0xFFFFEAD9),
    amount: 0.0,
    budget: 500.00,
  ),
  CategoryData(
    name: 'Housing',
    icon: Icons.home_outlined,
    iconColor: const Color(0xFF4B5563),
    bgColor: const Color(0xFFF3F4F6),
    amount: 0.0,
    budget: 1200.00,
  ),
  CategoryData(
    name: 'Entertainment',
    icon: Icons.movie_outlined,
    iconColor: const Color(0xFF6B7280),
    bgColor: const Color(0xFFF3F4F6),
    amount: 0.0,
    budget: 200.00,
  ),
  CategoryData(
    name: 'Transport',
    icon: Icons.directions_car_outlined,
    iconColor: const Color(0xFF3B82F6),
    bgColor: const Color(0xFFE0E7FF),
    amount: 0.0,
    budget: 300.00,
  ),
  CategoryData(
    name: 'Shopping',
    icon: Icons.shopping_bag_outlined,
    iconColor: const Color(0xFF8B5CF6),
    bgColor: const Color(0xFFEDE9FE),
    amount: 0.0,
    budget: 400.00,
  ),
];

final List<Transaction> mockTransactions = [];
