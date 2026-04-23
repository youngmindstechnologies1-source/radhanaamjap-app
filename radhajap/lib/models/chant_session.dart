class ChantSession {
  final DateTime date;
  int chantCount;
  int missedReminders;

  ChantSession({
    required this.date,
    this.chantCount = 0,
    this.missedReminders = 0,
  });

  Map<String, dynamic> toJson() => {
    'date': date.toIso8601String(),
    'chantCount': chantCount,
    'missedReminders': missedReminders,
  };

  factory ChantSession.fromJson(Map<String, dynamic> json) => ChantSession(
    date: DateTime.parse(json['date']),
    chantCount: json['chantCount'],
    missedReminders: json['missedReminders'],
  );
}