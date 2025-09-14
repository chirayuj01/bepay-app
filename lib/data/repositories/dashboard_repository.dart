import '../models/account_model.dart';
import '../models/transaction_model.dart';
import '../models/dashboard_models.dart';
import '../services/api_service.dart';

/// Repository implementation for financial dashboard data
class DashboardRepository {
  final ApiService _apiService = ApiService();

  /// Get account information
  Future<Account> getAccountInfo() async {
    try {
      return await _apiService.getAccountInfo();
    } catch (e) {
      throw Exception('Failed to fetch account info: $e');
    }
  }

  /// Get dashboard statistics
  Future<DashboardStats> getDashboardStats() async {
    try {
      return await _apiService.getDashboardStats();
    } catch (e) {
      throw Exception('Failed to fetch dashboard stats: $e');
    }
  }

  /// Get chart data for analytics
  Future<List<ChartData>> getChartData() async {
    try {
      return await _apiService.getChartData();
    } catch (e) {
      throw Exception('Failed to fetch chart data: $e');
    }
  }

  /// Get loyalty programs
  Future<List<LoyaltyProgram>> getLoyaltyPrograms() async {
    try {
      return await _apiService.getLoyaltyPrograms();
    } catch (e) {
      throw Exception('Failed to fetch loyalty programs: $e');
    }
  }

  /// Get recent transactions
  Future<List<Transaction>> getRecentTransactions() async {
    try {
      return await _apiService.getRecentTransactions();
    } catch (e) {
      throw Exception('Failed to fetch transactions: $e');
    }
  }
}
