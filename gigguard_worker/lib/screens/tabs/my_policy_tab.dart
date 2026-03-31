import 'package:flutter/material.dart';

class MyPolicyTab extends StatelessWidget {
  const MyPolicyTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryBlue = theme.colorScheme.primary;

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      children: [
        Row(
          children: [
            Icon(Icons.description, color: primaryBlue, size: 28),
            const SizedBox(width: 8),
            Text(
              'My Policy Details',
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Policy active banner
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.green.shade200),
          ),
          child: const Row(
            children: [
              Icon(Icons.verified_user, color: Colors.green),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Your Standard Plan is currently active and protecting your income.',
                  style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        _buildSectionHeader('Coverage Summary'),
        _buildInfoRow('Plan Name', 'Standard Plan'),
        _buildInfoRow('Coverage Period', '1 Apr 2026 - 7 Apr 2026'),
        _buildInfoRow('Premium Paid', '₹120'),
        _buildInfoRow('Weekly Coverage Cap', '₹3,000'),
        const SizedBox(height: 24),

        _buildSectionHeader('Included Disruptions'),
        _buildDisruptionItem('Heavy Rainfall', 'Triggered when > 10mm/hr'),
        _buildDisruptionItem('Severe Heat', 'Triggered when > 42°C'),
        _buildDisruptionItem('Air Quality (AQI)', 'Triggered when > 300 AQI'),
        _buildDisruptionItem('Platform Outage', 'Triggered on known server downtime'),
        const SizedBox(height: 24),

        _buildSectionHeader('Terms & Conditions'),
        const Text(
          'Payouts are processed automatically via parametric triggering. Payout rate is ₹60/hour during an active disruption. Limit overrides apply in case of fraud.',
          style: TextStyle(color: Colors.black54, fontSize: 13, height: 1.5),
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildDisruptionItem(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: Colors.green, size: 20),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
              Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
