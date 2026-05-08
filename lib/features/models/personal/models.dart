class Medicine {
  final String name;
  final int doseCount;
  final List<String> times;
  final DateTime startDate;
  final DateTime? endDate;

  Medicine({
    required this.name,
    required this.doseCount,
    required this.times,
    required this.startDate,
    this.endDate,
  });
}