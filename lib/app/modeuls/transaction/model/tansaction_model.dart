class TransactionModel {
  final String title;
  final String description;
  final String date;
  final double amount;
  final String remarks;
  final double balance;

  TransactionModel({
    required this.title,
    required this.description,
    required this.date,
    required this.amount,
    required this.remarks,
    required this.balance,
  });

  // Factory constructor to create object from JSON
  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      date: json['date'] ?? '',
      amount: (json['amount'] is int)
          ? (json['amount'] as int).toDouble()
          : (json['amount'] ?? 0.0).toDouble(),
      remarks: json['remarks'] ?? '',
      balance: (json['balance'] is int)
          ? (json['balance'] as int).toDouble()
          : (json['balance'] ?? 0.0).toDouble(),
    );
  }

  // Convert object to JSON
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'date': date,
      'amount': amount,
      'remarks': remarks,
      'balance': balance,
    };
  }
}
