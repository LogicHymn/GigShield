import 'package:flutter/material.dart';
import '../claims/file_claim_page.dart';

class ClaimsTab extends StatelessWidget {
  const ClaimsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryBlue = theme.colorScheme.primary;

    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          Text(
            'Auto-Claims History',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Your payouts are processed without you needing to do anything.',
            style: TextStyle(color: Colors.grey[600], fontSize: 13),
          ),
          const SizedBox(height: 24),
          
          _buildClaimCard(
            title: 'Heavy Rain - Mar 28',
            amount: '₹2,500',
            status: 'Approved & Paid',
            statusColor: Colors.green,
            events: [
              {'title': 'Event detected', 'done': true},
              {'title': 'Claim created', 'done': true},
              {'title': 'Fraud check passed', 'done': true},
              {'title': 'Payment processed', 'done': true},
            ]
          ),
          const SizedBox(height: 16),
          
          _buildClaimCard(
            title: 'Road Blockage - Mar 25',
            amount: '₹1,800',
            status: 'Processing',
            statusColor: Colors.orange,
            events: [
              {'title': 'Event detected', 'done': true},
              {'title': 'Claim created', 'done': true},
              {'title': 'Fraud check running', 'done': false},
              {'title': 'Payment processed', 'done': false},
            ]
          ),
          const SizedBox(height: 80),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FileClaimPage()),
          );
        },
        backgroundColor: primaryBlue,
        icon: const Icon(Icons.add_circle_outline, color: Colors.white),
        label: const Text('File a Claim (Demo)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildClaimCard({
    required String title,
    required String amount,
    required String status,
    required Color statusColor,
    required List<Map<String, dynamic>> events,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      color: Colors.white,
      child: ExpansionTile(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
            Text(amount, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle),
              ),
              const SizedBox(width: 6),
              Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12)),
            ],
          ),
        ),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Column(
              children: List.generate(events.length, (index) {
                final isDone = events[index]['done'] as bool;
                final isLast = index == events.length - 1;
                return _buildTimelineStep(events[index]['title'], isDone, isLast, statusColor);
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineStep(String title, bool isDone, bool isLast, Color statusColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: isDone ? statusColor : Colors.grey.shade300,
                shape: BoxShape.circle,
              ),
              child: isDone ? const Icon(Icons.check, size: 12, color: Colors.white) : null,
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 20,
                color: isDone ? statusColor : Colors.grey.shade300,
              ),
          ],
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: TextStyle(
            color: isDone ? Colors.black87 : Colors.grey[500],
            fontWeight: isDone ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
