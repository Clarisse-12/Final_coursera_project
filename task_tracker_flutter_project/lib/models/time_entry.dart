class TimeEntry {
  final String project;
  final String task;
  final double hours;
  final String notes;
  final DateTime date;

  TimeEntry({
    required this.project,
    required this.task,
    required this.hours,
    required this.notes,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'project': project,
        'task': task,
        'hours': hours,
        'notes': notes,
        'date': date.toIso8601String(),
      };

  factory TimeEntry.fromJson(Map<String, dynamic> json) => TimeEntry(
        project: json['project'],
        task: json['task'],
        hours: json['hours'],
        notes: json['notes'],
        date: DateTime.parse(json['date']),
      );
}
