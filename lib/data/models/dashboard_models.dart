/// Chart data model for financial analytics
class ChartData {
  final String label;
  final double value;
  final DateTime date;
  final String category;

  ChartData({
    required this.label,
    required this.value,
    required this.date,
    required this.category,
  });

  factory ChartData.fromJson(Map<String, dynamic> json) {
    return ChartData(
      label: json['label'] ?? '',
      value: (json['value'] ?? 0).toDouble(),
      date: DateTime.parse(json['date'] ?? DateTime.now().toIso8601String()),
      category: json['category'] ?? '',
    );
  }
}

/// Dashboard stats model
class DashboardStats {
  final double totalTurnover;
  final double currentPayouts;
  final double monthlyGrowth;
  final int completionPercentage;

  DashboardStats({
    required this.totalTurnover,
    required this.currentPayouts,
    required this.monthlyGrowth,
    required this.completionPercentage,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      totalTurnover: (json['totalTurnover'] ?? 0).toDouble(),
      currentPayouts: (json['currentPayouts'] ?? 0).toDouble(),
      monthlyGrowth: (json['monthlyGrowth'] ?? 0).toDouble(),
      completionPercentage: (json['completionPercentage'] ?? 0).toInt(),
    );
  }
}

/// Loyalty program model
class LoyaltyProgram {
  final String id;
  final String title;
  final String description;
  final String imageAsset;
  final String status;

  LoyaltyProgram({
    required this.id,
    required this.title,
    required this.description,
    required this.imageAsset,
    required this.status,
  });

  factory LoyaltyProgram.fromJson(Map<String, dynamic> json) {
    return LoyaltyProgram(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageAsset: json['imageAsset'] ?? '',
      status: json['status'] ?? 'coming_soon',
    );
  }
}
