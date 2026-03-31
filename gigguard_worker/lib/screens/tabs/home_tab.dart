import 'package:flutter/material.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryBlue = theme.colorScheme.primary;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Top Section (Welcome)
          _buildWelcomeSection(primaryBlue),
          const SizedBox(height: 20),

          // 4. Live Earnings Protection (CRITICAL - placed near top for visibility)
          _buildLiveProtectionCard(theme, primaryBlue),
          const SizedBox(height: 16),

          // 3. Coverage Section
          _buildCoverageCard(theme, primaryBlue),
          const SizedBox(height: 16),

          // 2. Active Plan Card
          _buildPlanCard(theme, primaryBlue),
          const SizedBox(height: 16),

          // 7. Account Health (Trust System)
          _buildTrustMeterCard(theme),
          const SizedBox(height: 16),

          // 5. Upcoming Risk Prediction
          _buildRiskPredictionCard(theme),
          const SizedBox(height: 16),

          // 6. Live Disruption Panel
          _buildDisruptionPanel(theme),
          const SizedBox(height: 40), // Bottom padding
        ],
      ),
    );
  }

  Widget _buildWelcomeSection(Color primaryBlue) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome back, Rahul',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.location_on, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  'Bengaluru',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.green.withOpacity(0.5)),
          ),
          child: const Row(
            children: [
              Icon(Icons.verified_user, color: Colors.green, size: 14),
              SizedBox(width: 4),
              Text(
                'Protected',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // THE MONEY SCREEN
  Widget _buildLiveProtectionCard(ThemeData theme, Color primaryBlue) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -20,
            child: Icon(
              Icons.flash_on,
              size: 140,
              color: Colors.white.withOpacity(0.05),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Colors.greenAccent,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.bolt, color: Colors.black, size: 16),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'Coverage Activated',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.redAccent.withOpacity(0.5)),
                      ),
                      child: const Text(
                        'Heavy Rain',
                        style: TextStyle(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Text(
                  'Earned So Far (Auto-Payout)',
                  style: TextStyle(color: Colors.white60, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      '₹180',
                      style: TextStyle(
                        color: Colors.greenAccent,
                        fontSize: 48,
                        height: 1,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.greenAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ), // Live indicator dot
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Payout Rate', style: TextStyle(color: Colors.white60, fontSize: 12)),
                            SizedBox(height: 4),
                            Text('₹60/hour', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          ],
                        ),
                      ),
                      Container(width: 1, height: 30, color: Colors.white24),
                      const Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(left: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Active Since', style: TextStyle(color: Colors.white60, fontSize: 12)),
                              SizedBox(height: 4),
                              Text('5:30 PM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoverageCard(ThemeData theme, Color primaryBlue) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Weekly Coverage limit',
              style: TextStyle(color: Colors.black54, fontSize: 13, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total Coverage', style: TextStyle(color: Colors.black54, fontSize: 12)),
                    SizedBox(height: 2),
                    Text('₹3000', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Used', style: TextStyle(color: Colors.black54, fontSize: 12)),
                    SizedBox(height: 2),
                    Text('₹800', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Remaining', style: TextStyle(color: Colors.black54, fontSize: 12)),
                    SizedBox(height: 2),
                    Text('₹2200', style: TextStyle(color: Color(0xFF0D47A1), fontWeight: FontWeight.w900, fontSize: 18)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: const LinearProgressIndicator(
                value: 800 / 3000,
                minHeight: 8,
                backgroundColor: Color(0xFFE2E8F0),
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF0D47A1)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanCard(ThemeData theme, Color primaryBlue) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue.shade100),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Icon(Icons.shield, color: primaryBlue),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Standard Plan', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                    Text('Paid: ₹120', style: TextStyle(fontWeight: FontWeight.w800, color: Colors.green)),
                  ],
                ),
                const SizedBox(height: 4),
                Text('Valid: 1 Apr – 7 Apr', style: TextStyle(color: Colors.grey[700], fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrustMeterCard(ThemeData theme) {
    const int currentStrikes = 2; // "At Risk"
    const int maxStrikes = 8;
    
    // Meter logic
    Color statusColor = Colors.orange;
    String trustStatus = 'At Risk';
    String penaltyInfo = 'Next violation → ₹20 charge';

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Colors.orange, width: 1.5),
      ),
      color: Colors.orange.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.gavel_rounded, color: statusColor, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Account Health',
                  style: TextStyle(fontWeight: FontWeight.w800, color: Colors.orange.shade900),
                ),
                const Spacer(),
                Text(
                  'Trust Score: $currentStrikes/$maxStrikes ($trustStatus)',
                  style: TextStyle(fontWeight: FontWeight.w700, color: statusColor, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: List.generate(maxStrikes, (index) {
                bool isFilled = index < currentStrikes;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: isFilled ? statusColor : Colors.orange.shade200,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.info_outline, size: 14, color: Colors.black54),
                const SizedBox(width: 6),
                Text(
                  'Penalty: $penaltyInfo',
                  style: const TextStyle(fontSize: 12, color: Colors.black87, fontWeight: FontWeight.w500),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildRiskPredictionCard(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: const Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: Colors.red, size: 36),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Upcoming Risk', style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold)),
                    Text('HIGH (80%)', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w900)),
                  ],
                ),
                SizedBox(height: 4),
                Text('Rain expected at 6 PM', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisruptionPanel(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Live Disruption Panel',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildPanelItem('Rain', 'Heavy', true, Icons.water_drop)),
            const SizedBox(width: 12),
            Expanded(child: _buildPanelItem('AQI', '210 POOR', true, Icons.air)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildPanelItem('Temp', '39°C', true, Icons.thermostat)),
            const SizedBox(width: 12),
            Expanded(child: _buildPanelItem('Platform', 'Normal', false, Icons.delivery_dining)),
          ],
        ),
      ],
    );
  }

  Widget _buildPanelItem(String title, String value, bool isAlert, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isAlert ? Colors.orange.shade50 : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isAlert ? Colors.orange.shade200 : Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(icon, color: isAlert ? Colors.orange : Colors.grey[600], size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 11)),
                Text(
                  value,
                  style: TextStyle(
                    fontWeight: isAlert ? FontWeight.w800 : FontWeight.w600,
                    color: isAlert ? Colors.orange.shade900 : Colors.black87,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
