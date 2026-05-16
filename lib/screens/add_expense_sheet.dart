import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/app_models.dart';

class AddExpenseSheet extends StatefulWidget {
  const AddExpenseSheet({super.key});

  @override
  State<AddExpenseSheet> createState() => _AddExpenseSheetState();
}

class _AddExpenseSheetState extends State<AddExpenseSheet> {
  int _selectedDateSegment = 0; // 0: Today, 1: Yesterday, 2: Custom
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  String? _selectedCategory;

  @override
  void dispose() {
    _amountController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF8F9FA),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 24, right: 24, top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24, // Keyboard safe
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Center(
            child: Container(
              width: 40, height: 4,
              decoration: BoxDecoration(color: Colors.grey.shade400, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('New Expense', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
            ],
          ),
          const SizedBox(height: 32),
          
          // Amount Input Area
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text('₱', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Color(0xFF16C07B))),
              const SizedBox(width: 16),
              Expanded(
                child: TextField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*')),
                  ],
                  style: const TextStyle(fontSize: 56, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
                  textAlign: TextAlign.center,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: '0.00',
                    hintStyle: TextStyle(color: Color(0xFFD1D5DB)),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Column(
                children: [
                  GestureDetector(
                    onTap: _incrementAmount,
                    child: Icon(Icons.arrow_drop_up, color: Colors.grey.shade500, size: 32),
                  ),
                  GestureDetector(
                    onTap: _decrementAmount,
                    child: Icon(Icons.arrow_drop_down, color: Colors.grey.shade500, size: 32),
                  ),
                ],
              )
            ],
          ),
          const Center(
            child: Text('ENTER AMOUNT', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          ),
          const SizedBox(height: 40),

          // Forms
          _buildLabel('TITLE / MERCHANT'),
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              hintText: 'e.g. Starbucks, Amazon...',
              hintStyle: TextStyle(color: Colors.grey.shade500),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
            ),
          ),
          const SizedBox(height: 24),

          _buildLabel('CATEGORY'),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: _selectedCategory,
                hint: const Text('Select Category'),
                icon: const Icon(Icons.keyboard_arrow_down),
                items: mockCategories.map((cat) {
                  return DropdownMenuItem<String>(value: cat.name, child: Text(cat.name));
                }).toList(),
                onChanged: (val) => setState(() => _selectedCategory = val),
              ),
            ),
          ),
          const SizedBox(height: 24),

          _buildLabel('DATE'),
          Container(
            height: 48,
            decoration: BoxDecoration(color: const Color(0xFFE5E7EB), borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                _buildSegment(0, 'Today'),
                _buildSegment(1, 'Yesterday'),
                _buildSegment(2, 'Custom'),
              ],
            ),
          ),
          const SizedBox(height: 40),

          // Save Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton.icon(
              onPressed: _saveExpense,
              icon: const Icon(Icons.check, color: Colors.white),
              label: const Text('Save Expense', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF16C07B),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
            ),
          ),
          ],
        ),
      ),
    );
  }

  void _saveExpense() {
    final amount = double.tryParse(_amountController.text) ?? 0.0;
    if (amount <= 0) return;

    final title = _titleController.text.isNotEmpty ? _titleController.text : 'New Expense';

    mockTransactions.insert(0, Transaction(
      merchant: title,
      date: DateTime.now(),
      amount: -amount,
      icon: Icons.receipt_long_outlined,
    ));

    if (_selectedCategory != null) {
      try {
        final cat = mockCategories.firstWhere((c) => c.name == _selectedCategory);
        cat.amount += amount;
      } catch (e) {}
    }

    Navigator.pop(context);
  }

  void _incrementAmount() {
    final currentVal = double.tryParse(_amountController.text) ?? 0.0;
    _amountController.text = (currentVal + 1).toStringAsFixed(2);
  }

  void _decrementAmount() {
    final currentVal = double.tryParse(_amountController.text) ?? 0.0;
    if (currentVal >= 1) {
      _amountController.text = (currentVal - 1).toStringAsFixed(2);
    } else {
      _amountController.text = '0.00';
    }
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF4B5563), letterSpacing: 1.0)),
    );
  }

  Widget _buildSegment(int index, String title) {
    final isSelected = _selectedDateSegment == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedDateSegment = index),
        child: Container(
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF16C07B) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : const Color(0xFF4B5563),
            ),
          ),
        ),
      ),
    );
  }
}
