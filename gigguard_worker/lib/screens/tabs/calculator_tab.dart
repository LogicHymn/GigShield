import 'package:flutter/material.dart';

class CalculatorTab extends StatefulWidget {
  const CalculatorTab({super.key});

  @override
  State<CalculatorTab> createState() => _CalculatorTabState();
}

class _CalculatorTabState extends State<CalculatorTab> {
  final TextEditingController _incomeController = TextEditingController(text: '800');
  final TextEditingController _hoursController = TextEditingController(text: '8');

  int get _dailyIncome => int.tryParse(_incomeController.text) ?? 0;
  int get _protectedThisWeek {
    // Mock calculation: Cap is around 3-4x daily income.
    return _dailyIncome * 4;
  }

  @override
  void dispose() {
    _incomeController.dispose();
    _hoursController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryBlue = theme.colorScheme.primary;

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      children: [
        Row(
          children: [
            Icon(Icons.calculate, color: primaryBlue, size: 28),
            const SizedBox(width: 8),
            Text(
              'Earnings Calculator',
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'A planning tool to see your estimated coverage cap based on your input.',
          style: TextStyle(color: Colors.grey[600], fontSize: 13),
        ),
        const SizedBox(height: 32),
        
        // Inputs mapping
        _buildInputField('Daily Income (₹)', _incomeController),
        const SizedBox(height: 16),
        _buildInputField('Working Hours / Day', _hoursController),
        const SizedBox(height: 32),

        // Display Card
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [primaryBlue, const Color(0xFF1E3A8A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: primaryBlue.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              const Icon(Icons.shield, color: Colors.white, size: 48),
              const SizedBox(height: 16),
              const Text(
                'Protected This Week',
                style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Text(
                '₹$_protectedThisWeek',
                style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w900, height: 1),
              ),
              const SizedBox(height: 16),
              const Text(
                'This is your estimated coverage cap if disruptions occur.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInputField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      onChanged: (val) => setState(() {}),
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }
}
