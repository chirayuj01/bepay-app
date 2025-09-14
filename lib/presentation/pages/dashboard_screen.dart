import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';
import '../../core/theme/app_colors.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DashboardController>();

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 768;
        final isTablet = constraints.maxWidth < 1200;

        if (isMobile) {
          return _buildMobileLayout(controller);
        } else if (isTablet) {
          return _buildTabletLayout(controller);
        } else {
          return _buildDesktopLayout(controller);
        }
      },
    );
  }

  Widget _buildDesktopLayout(DashboardController controller) {
    return Container(
      color: const Color(0xFFF8F9FA),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left Column (Main Content)
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Row: Credit Card + Stats (Payouts and Turnover in row)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Credit Card
                      Expanded(
                        flex: 2,
                        child: _buildCreditCard(),
                      ),
                      const SizedBox(width: 32),
                      // Stats Cards in Row
                      Expanded(
                        flex: 1,
                        child: Row(
                          children: [
                            Expanded(
                              child: _buildStatCard(
                                icon: Icons.payment_outlined,
                                title: 'Payouts',
                                subtitle: 'Current Payouts',
                                amount: '\$ 3,877.10',
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildStatCard(
                                icon: Icons.sync_alt_outlined,
                                title: 'Turnover',
                                subtitle: 'Current Payouts',
                                amount: '\$ 3,877.10',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Account Info Section
                  const Text(
                    'My Account Info',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3436),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Balance Section
                  _buildBalanceSection(),
                  const SizedBox(height: 32),

                  // Action Buttons
                  _buildActionButtons(),
                  const SizedBox(height: 40),

                  // Loyalty Program Cards
                  Row(
                    children: [
                      Expanded(
                        child: _buildLoyaltyCard(
                          'Loyalty program coming soon for the merchants',
                          'Soon launching the loyalty program',
                          const LinearGradient(
                            colors: [Color(0xFF6C5CE7), Color(0xFFA29BFE)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildLoyaltyCard(
                          'Loyalty program coming soon for the merchants',
                          'Soon launching the loyalty program',
                          const LinearGradient(
                            colors: [Color(0xFF0984E3), Color(0xFF74B9FF)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildLoyaltyCard(
                          'Loyalty program coming soon for the merchants',
                          'Soon launching the loyalty program',
                          const LinearGradient(
                            colors: [Color(0xFFD63031), Color(0xFFE17055)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 40),

            // Right Column
            SizedBox(
              width: 380,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Total Monthly Turnover with Chart
                  _buildMonthlyTurnoverCard(),
                  const SizedBox(height: 24),

                  // Circular Progress Widget
                  _buildCircularProgressCard(),
                  const SizedBox(height: 24),

                  // Total Monthly Tokens Card
                  _buildTokensCard(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabletLayout(DashboardController controller) {
    return Container(
      color: const Color(0xFFF8F9FA),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Credit Card + Stats
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: _buildCreditCard(),
                ),
                const SizedBox(width: 24),
                Expanded(
                  flex: 2,
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          icon: Icons.payment_outlined,
                          title: 'Payouts',
                          subtitle: 'Current Payouts',
                          amount: '\$ 3,877.10',
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildStatCard(
                          icon: Icons.sync_alt_outlined,
                          title: 'Turnover',
                          subtitle: 'Current Payouts',
                          amount: '\$ 3,877.10',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'My Account Info',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D3436),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildBalanceSection(),
                      const SizedBox(height: 32),
                      _buildActionButtons(),
                      const SizedBox(height: 32),
                      _buildLoyaltyCardsRow(),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                SizedBox(
                  width: 300,
                  child: Column(
                    children: [
                      _buildMonthlyTurnoverCard(),
                      const SizedBox(height: 24),
                      _buildCircularProgressCard(),
                      const SizedBox(height: 24),
                      _buildTokensCard(),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileLayout(DashboardController controller) {
    return Container(
      color: const Color(0xFFF8F9FA),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Credit Card
            _buildCreditCard(),
            const SizedBox(height: 16),

            // Stats Cards in Row
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.payment_outlined,
                    title: 'Payouts',
                    subtitle: 'Current Payouts',
                    amount: '\$ 3,877.10',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.sync_alt_outlined,
                    title: 'Turnover',
                    subtitle: 'Current Payouts',
                    amount: '\$ 3,877.10',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Total Monthly Turnover Card
            _buildMonthlyTurnoverCard(),
            const SizedBox(height: 24),

            // Account Info Section
            const Text(
              'My Account Info',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3436),
              ),
            ),
            const SizedBox(height: 16),

            _buildBalanceSection(),
            const SizedBox(height: 24),

            _buildActionButtons(),
            const SizedBox(height: 24),

            _buildCircularProgressCard(),
            const SizedBox(height: 24),

            _buildTokensCard(),
            const SizedBox(height: 24),

            _buildLoyaltyCardsColumn(),
          ],
        ),
      ),
    );
  }

  Widget _buildCreditCard() {
    return Container(
      height: 220,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2C2C),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          // Card chip
          Positioned(
            top: 0,
            left: 0,
            child: Container(
              width: 45,
              height: 30,
              decoration: BoxDecoration(
                color: const Color(0xFF4A4A4A),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(
                Icons.credit_card,
                color: Colors.white70,
                size: 18,
              ),
            ),
          ),
          // bepay logo
          Positioned(
            top: 60,
            left: 0,
            child: Row(
              children: [
                Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(
                    Icons.apps,
                    color: Colors.black,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'bepay',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          // Premium Card text
          const Positioned(
            bottom: 0,
            left: 0,
            child: Text(
              'Premium Card',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String amount,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2C),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2D3436),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF636E72),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            amount,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D3436),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceSection() {
    return Center(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Arshi\'s Wallets balance',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF636E72),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 20,
                height: 12,
                decoration: BoxDecoration(
                  color: const Color(0xFF636E72),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.visibility,
                size: 18,
                color: Color(0xFF636E72),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            '\$ 6,53,877.09',
            style: TextStyle(
              fontSize: 52,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D3436),
              height: 1.1,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Today',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF636E72),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: Color(0xFF636E72),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              const Text(
                '\$2.56',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2D3436),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildActionButton(Icons.send_outlined, 'Send'),
        _buildActionButton(Icons.download_outlined, 'Receive'),
        _buildActionButton(Icons.link_outlined, 'Pay Link'),
        _buildActionButton(Icons.swap_horiz_outlined, 'Swap'),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: const Color(0xFFF8F9FA),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFE9ECEF),
              width: 1,
            ),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF636E72),
            size: 26,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF636E72),
          ),
        ),
      ],
    );
  }

  Widget _buildMonthlyTurnoverCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: const Text(
                  'Total Monthly Turnover',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF636E72),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF00B894).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '+\$ 2,937',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF00B894),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            '\$ 2,73,937',
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D3436),
            ),
          ),
          const SizedBox(height: 24),

          // Time period selector - Made scrollable to prevent overflow
          SizedBox(
            height: 36,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildPeriodButton('Week', false),
                  const SizedBox(width: 8),
                  _buildPeriodButton('Month', true),
                  const SizedBox(width: 8),
                  _buildPeriodButton('Year', false),
                  const SizedBox(width: 8),
                  _buildPeriodButton('Custom', false),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Bar Chart - Made more responsive
          SizedBox(
            height: 180,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(child: _buildBarColumn('Jan', 0.4, false)),
                    Expanded(child: _buildBarColumn('Feb', 0.8, false)),
                    Expanded(child: _buildBarColumn('Mar', 0.3, false)),
                    Expanded(child: _buildBarColumn('Apr', 0.6, false)),
                    Expanded(child: _buildBarColumn('May', 1.0, true)),
                    Expanded(child: _buildBarColumn('Jun', 0.5, false)),
                    Expanded(child: _buildBarColumn('Jul', 0.7, false)),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodButton(String period, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF2C2C2C) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        period,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: isSelected ? Colors.white : const Color(0xFF636E72),
        ),
      ),
    );
  }

  Widget _buildBarColumn(String label, double height, bool isHighlighted) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (isHighlighted)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF2C2C2C),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                '\$ 653.09',
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          Container(
            width: 24,
            height: height * 100,
            decoration: BoxDecoration(
              color: isHighlighted ? const Color(0xFF2C2C2C) : const Color(0xFFE9ECEF),
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: isHighlighted ? const Color(0xFF2C2C2C) : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: isHighlighted ? Colors.white : const Color(0xFF636E72),
                fontWeight: isHighlighted ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircularProgressCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2C2C),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Plan for May',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Completed',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: SizedBox(
              width: 120,
              height: 120,
              child: Stack(
                children: [
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: CircularProgressIndicator(
                      value: 0.72,
                      strokeWidth: 8,
                      backgroundColor: Colors.white.withOpacity(0.2),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  const Positioned.fill(
                    child: Center(
                      child: Text(
                        '72%',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTokensCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          'Total Monthly Tokens',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF636E72),
          ),
        ),
      ),
    );
  }

  Widget _buildLoyaltyCardsRow() {
    return Row(
      children: [
        Expanded(
          child: _buildLoyaltyCard(
            'Loyalty program coming soon for the merchants',
            'Soon launching the loyalty program',
            const LinearGradient(
              colors: [Color(0xFF6C5CE7), Color(0xFFA29BFE)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildLoyaltyCard(
            'Loyalty program coming soon for the merchants',
            'Soon launching the loyalty program',
            const LinearGradient(
              colors: [Color(0xFF0984E3), Color(0xFF74B9FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildLoyaltyCard(
            'Loyalty program coming soon for the merchants',
            'Soon launching the loyalty program',
            const LinearGradient(
              colors: [Color(0xFFD63031), Color(0xFFE17055)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoyaltyCardsColumn() {
    return Column(
      children: [
        _buildLoyaltyCard(
          'Loyalty program coming soon for the merchants',
          'Soon launching the loyalty program',
          const LinearGradient(
            colors: [Color(0xFF6C5CE7), Color(0xFFA29BFE)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        const SizedBox(height: 16),
        _buildLoyaltyCard(
          'Loyalty program coming soon for the merchants',
          'Soon launching the loyalty program',
          const LinearGradient(
            colors: [Color(0xFF0984E3), Color(0xFF74B9FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        const SizedBox(height: 16),
        _buildLoyaltyCard(
          'Loyalty program coming soon for the merchants',
          'Soon launching the loyalty program',
          const LinearGradient(
            colors: [Color(0xFFD63031), Color(0xFFE17055)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ],
    );
  }

  Widget _buildLoyaltyCard(
    String title,
    String subtitle,
    LinearGradient gradient,
  ) {
    return Container(
      height: 160,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white70,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
