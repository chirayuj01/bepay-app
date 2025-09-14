import 'package:get/get.dart';
import '../../data/models/account_model.dart';
import '../../data/models/transaction_model.dart';
import '../../data/models/dashboard_models.dart';
import '../../data/repositories/dashboard_repository.dart';

/// Dashboard controller for state management
class DashboardController extends GetxController {
  final DashboardRepository _repository = DashboardRepository();

  // Observable variables
  final _isLoading = false.obs;
  final _account = Rxn<Account>();
  final _dashboardStats = Rxn<DashboardStats>();
  final _chartData = <ChartData>[].obs;
  final _loyaltyPrograms = <LoyaltyProgram>[].obs;
  final _transactions = <Transaction>[].obs;
  final _selectedTimeFilter = 'Month'.obs;

  // Getters
  bool get isLoading => _isLoading.value;
  Account? get account => _account.value;
  DashboardStats? get dashboardStats => _dashboardStats.value;
  List<ChartData> get chartData => _chartData;
  List<LoyaltyProgram> get loyaltyPrograms => _loyaltyPrograms;
  List<Transaction> get transactions => _transactions;
  String get selectedTimeFilter => _selectedTimeFilter.value;

  @override
  void onInit() {
    super.onInit();
    loadDashboardData();
  }

  /// Load all dashboard data
  Future<void> loadDashboardData() async {
    try {
      _isLoading.value = true;

      // Load data in parallel
      final results = await Future.wait([
        _repository.getAccountInfo(),
        _repository.getDashboardStats(),
        _repository.getChartData(),
        _repository.getLoyaltyPrograms(),
        _repository.getRecentTransactions(),
      ]);

      _account.value = results[0] as Account;
      _dashboardStats.value = results[1] as DashboardStats;
      _chartData.value = results[2] as List<ChartData>;
      _loyaltyPrograms.value = results[3] as List<LoyaltyProgram>;
      _transactions.value = results[4] as List<Transaction>;

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load dashboard data: $e',
        snackPosition: SnackPosition.TOP,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  /// Change time filter for chart
  void changeTimeFilter(String filter) {
    _selectedTimeFilter.value = filter;
    // In a real app, you would reload chart data based on the filter
    // For now, we'll keep the mock data
  }

  /// Refresh dashboard data
  Future<void> refreshData() async {
    await loadDashboardData();
  }

  /// Toggle account balance visibility
  void toggleBalanceVisibility() {
    if (_account.value != null) {
      _account.value = Account(
        id: _account.value!.id,
        name: _account.value!.name,
        balance: _account.value!.balance,
        currency: _account.value!.currency,
        type: _account.value!.type,
        isVisible: !_account.value!.isVisible,
      );
    }
  }
}
