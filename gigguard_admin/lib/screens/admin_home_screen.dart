import 'package:flutter/material.dart';

import '../data/admin_mock.dart';
import '../theme/admin_theme.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AdminMock.stats;
    return Scaffold(
      appBar: AppBar(title: const Text('GigGuard Admin')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Operations overview', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, c) {
              final w = c.maxWidth;
              final cols = w > 900 ? 4 : 2;
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: cols,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.4,
                children: [
                  _StatCard('Total workers', '${s.totalWorkers}'),
                  _StatCard('Active policies', '${s.activePolicies}'),
                  _StatCard('Total payouts (₹)', '${(s.totalPayouts / 100000).toStringAsFixed(2)}L'),
                  _StatCard('Pending claims', '${s.pendingClaims}'),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Text('Live disruption events', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          ...AdminMock.events.map(
            (e) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                title: Text(e.title),
                subtitle: Text('${e.zone} · ${e.severity}'),
                trailing: Chip(
                  label: Text(e.triggered ? 'Triggered' : 'Monitoring'),
                  backgroundColor: e.triggered ? AdminColors.accent.withValues(alpha: 0.15) : null,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Risk map (mock)', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          const Text(
            'Backend will plot GeoJSON / heatmap. Below: city risk scores for demo.',
            style: TextStyle(color: Colors.white54, fontSize: 13),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: AdminMock.zones
                    .map(
                      (z) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Expanded(child: Text(z.name)),
                            Text('${z.riskScore}/100', style: const TextStyle(fontWeight: FontWeight.w700)),
                            const SizedBox(width: 12),
                            Expanded(
                              flex: 2,
                              child: LinearProgressIndicator(
                                value: z.riskScore / 100,
                                backgroundColor: AdminColors.border,
                                color: AdminColors.accent,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
            const SizedBox(height: 6),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
