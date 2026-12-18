class Expense {
  final int id;
  final String title;
  final double amount;
  final String category;
  final String date;
  final String? description;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.description,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      title: json['title'],
      amount: double.parse(json['amount'].toString()),
      category: json['category'],
      date: json['date'],
      description: json['description'],
    );
  }
}
