import 'package:dio/dio.dart';
import '../models/account_model.dart';
import '../models/transaction_model.dart';
import '../models/dashboard_models.dart';

/// Mock API service for financial dashboard data
class ApiService {
  final Dio _dio = Dio();

  /// Simulate API delay for realistic behavior
  Future<void> _simulateApiDelay() async {
    await Future.delayed(const Duration(milliseconds: 800));
  }

  /// Get account information
  Future<Account> getAccountInfo() async {
    await _simulateApiDelay();

    return Account(
      id: '1',
      name: "Arshi's Wallets",
      balance: 653877.09,
      currency: 'USD',
      type: 'wallet',
    );
  }

  /// Get dashboard statistics
  Future<DashboardStats> getDashboardStats() async {
    await _simulateApiDelay();

    return DashboardStats(
      totalTurnover: 273937.0,
      currentPayouts: 3877.10,
      monthlyGrowth: 2937.0,
      completionPercentage: 72,
    );
  }

  /// Get chart data for analytics
  Future<List<ChartData>> getChartData() async {
    await _simulateApiDelay();

    return [
      ChartData(
        label: 'Jan',
        value: 45000,
        date: DateTime(2024, 1, 1),
        category: 'monthly',
      ),
      ChartData(
        label: 'Feb',
        value: 65309,
        date: DateTime(2024, 2, 1),
        category: 'monthly',
      ),
      ChartData(
        label: 'Mar',
        value: 35000,
        date: DateTime(2024, 3, 1),
        category: 'monthly',
      ),
      ChartData(
        label: 'Apr',
        value: 55000,
        date: DateTime(2024, 4, 1),
        category: 'monthly',
      ),
      ChartData(
        label: 'May',
        value: 65309,
        date: DateTime(2024, 5, 1),
        category: 'monthly',
      ),
      ChartData(
        label: 'Jun',
        value: 25000,
        date: DateTime(2024, 6, 1),
        category: 'monthly',
      ),
      ChartData(
        label: 'Jul',
        value: 30000,
        date: DateTime(2024, 7, 1),
        category: 'monthly',
      ),
    ];
  }

  /// Get loyalty programs
  Future<List<LoyaltyProgram>> getLoyaltyPrograms() async {
    await _simulateApiDelay();

    return [
      LoyaltyProgram(
        id: '1',
        title: 'Loyalty program coming soon for the merchants',
        description: 'Soon launching the loyalty program',
        imageAsset: 'loyalty_1',
        status: 'coming_soon',
      ),
      LoyaltyProgram(
        id: '2',
        title: 'Loyalty program coming soon for the merchants',
        description: 'Soon launching the loyalty program',
        imageAsset: 'loyalty_2',
        status: 'coming_soon',
      ),
      LoyaltyProgram(
        id: '3',
        title: 'Loyalty program coming soon for the merchants',
        description: 'Soon launching the loyalty program',
        imageAsset: 'loyalty_3',
        status: 'coming_soon',
      ),
    ];
  }

  /// Get recent transactions
  Future<List<Transaction>> getRecentTransactions() async {
    await _simulateApiDelay();

    return [
      Transaction(
        id: '1',
        type: 'credit',
        amount: 2.56,
        date: DateTime.now(),
        description: 'Daily earnings',
        category: 'earnings',
      ),
      Transaction(
        id: '2',
        type: 'debit',
        amount: 150.00,
        date: DateTime.now().subtract(const Duration(days: 1)),
        description: 'Transfer to bank',
        category: 'transfer',
      ),
    ];
  }
}
