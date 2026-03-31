import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isEnglish = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryBlue = theme.colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Profile
            _buildProfileHeader(),
            const SizedBox(height: 24),

            // Wallet Balance
            _buildWalletCard(primaryBlue),
            const SizedBox(height: 24),

            // Personal Work Info
            _buildSectionTitle('Work Details'),
            _buildInfoCard([
              _buildInfoRow(Icons.location_city, 'City', 'Bengaluru'),
              const Divider(),
              _buildInfoRow(Icons.delivery_dining, 'Platform', 'Zomato'),
              const Divider(),
              _buildInfoRow(Icons.badge, 'Rider ID', 'ZOM-184920'),
              const Divider(),
              _buildInfoRow(Icons.currency_rupee, 'Avg Daily Income', '₹800 / day'),
            ]),
            const SizedBox(height: 24),

            // Account Health & Trust (The core fraud metrics)
            _buildSectionTitle('Trust & Health Stats'),
            _buildInfoCard([
              _buildStatRow(Icons.gavel, 'Fake Claims Detected', '1', Colors.orange),
              const Divider(),
              _buildStatRow(Icons.block, 'Temporary Bans', '0', Colors.red),
              const Divider(),
              _buildStatRow(Icons.cancel, 'Permanent Bans', '0', Colors.red),
              const Divider(),
              _buildStatRow(Icons.payments, 'Successful Payouts', '12', Colors.green),
            ]),
            const SizedBox(height: 24),

            // Settings
            _buildSectionTitle('Settings'),
            _buildInfoCard([
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.language, color: Colors.grey[600]),
                      const SizedBox(width: 12),
                      const Text('Language', style: TextStyle(fontWeight: FontWeight.w500)),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        _isEnglish ? 'English' : 'Hindi',
                        style: TextStyle(
                          color: primaryBlue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Switch(
                        value: _isEnglish,
                        onChanged: (val) => setState(() => _isEnglish = val),
                        activeColor: primaryBlue,
                      ),
                    ],
                  ),
                ],
              ),
            ]),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        const CircleAvatar(
          radius: 48,
          backgroundColor: Color(0xFFE2E8F0),
          backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
        ),
        const SizedBox(height: 16),
        const Text(
          'Rahul Sharma',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          '+91 98765 43210',
          style: TextStyle(color: Colors.grey[700], fontSize: 14),
        ),
        Text(
          'rahul.sharma@worker.in',
          style: TextStyle(color: Colors.grey[700], fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildWalletCard(Color primaryBlue) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primaryBlue,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: primaryBlue.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.account_balance_wallet, color: Colors.white.withOpacity(0.9)),
              const SizedBox(width: 8),
              Text(
                'Wallet Balance',
                style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            '₹4,250.00',
            style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900, height: 1),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildWalletAction('Withdraw', Icons.download),
              const SizedBox(width: 12),
              _buildWalletAction('Top-up Plan', Icons.arrow_upward),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildWalletAction(String title, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 16),
            const SizedBox(width: 6),
            Text(
              title,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 4),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: children.map((e) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: e,
        )).toList(),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: Colors.grey[600]),
            const SizedBox(width: 12),
            Text(label, style: TextStyle(color: Colors.grey[800], fontWeight: FontWeight.w500)),
          ],
        ),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    );
  }

  Widget _buildStatRow(IconData icon, String label, String value, Color highlightColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: highlightColor.withOpacity(0.7)),
            const SizedBox(width: 12),
            Text(label, style: TextStyle(color: Colors.grey[800], fontWeight: FontWeight.w500)),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          decoration: BoxDecoration(
            color: highlightColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            value,
            style: TextStyle(fontWeight: FontWeight.w900, color: highlightColor),
          ),
        ),
      ],
    );
  }
}
