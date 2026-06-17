class Task {
  final String id;
  final String title;
  final String duration;
  final String startTime;
  final String endTime;
  final bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.duration,
    required this.startTime,
    required this.endTime,
    this.isCompleted = false,
  });
}
