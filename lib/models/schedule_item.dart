class ScheduleItem {
  final String id;
  final String title;
  final String time; // "HH:mm"
  final bool isDone;
  final bool notify;

  ScheduleItem({
    required this.id,
    required this.title,
    required this.time,
    this.isDone = false,
    this.notify = true,
  });

  ScheduleItem copyWith({
    String? title,
    String? time,
    bool? isDone,
    bool? notify,
  }) {
    return ScheduleItem(
      id: id,
      title: title ?? this.title,
      time: time ?? this.time,
      isDone: isDone ?? this.isDone,
      notify: notify ?? this.notify,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'time': time,
        'isDone': isDone,
        'notify': notify,
      };

  factory ScheduleItem.fromJson(Map<String, dynamic> json) => ScheduleItem(
        id: json['id'] as String,
        title: json['title'] as String,
        time: json['time'] as String,
        isDone: json['isDone'] as bool? ?? false,
        notify: json['notify'] as bool? ?? true,
      );
}
