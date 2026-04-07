import 'package:flutter/material.dart';

class TaskModel {
  final String id;
  final String title;
  final String category;
  final DateTime date;
  final TimeOfDay startTime;
  final TimeOfDay endTime;
  final int urgency;       // 1–5 scale
  final int importance;    // 1–5 scale
  final double estimatedEffortHours;
  final String energyLevel; // 'low' | 'medium' | 'high'

  TaskModel({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.urgency,
    required this.importance,
    required this.estimatedEffortHours,
    required this.energyLevel,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'date': date.toIso8601String(),
      'startTime': '${startTime.hour}:${startTime.minute}',
      'endTime': '${endTime.hour}:${endTime.minute}',
      'urgency': urgency,
      'importance': importance,
      'estimatedEffortHours': estimatedEffortHours,
      'energyLevel': energyLevel,
    };
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    final startParts = (json['startTime'] as String).split(':');
    final endParts = (json['endTime'] as String).split(':');
    return TaskModel(
      id: json['id'],
      title: json['title'],
      category: json['category'],
      date: DateTime.parse(json['date']),
      startTime: TimeOfDay(
        hour: int.parse(startParts[0]),
        minute: int.parse(startParts[1]),
      ),
      endTime: TimeOfDay(
        hour: int.parse(endParts[0]),
        minute: int.parse(endParts[1]),
      ),
      urgency: json['urgency'],
      importance: json['importance'],
      estimatedEffortHours: (json['estimatedEffortHours'] as num).toDouble(),
      energyLevel: json['energyLevel'],
    );
  }

  TaskModel copyWith({
    String? id,
    String? title,
    String? category,
    DateTime? date,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
    int? urgency,
    int? importance,
    double? estimatedEffortHours,
    String? energyLevel,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      urgency: urgency ?? this.urgency,
      importance: importance ?? this.importance,
      estimatedEffortHours: estimatedEffortHours ?? this.estimatedEffortHours,
      energyLevel: energyLevel ?? this.energyLevel,
    );
  }

  /// Priority score: weighted sum of urgency + importance
  double get priorityScore => (urgency * 0.6) + (importance * 0.4);

  /// Duration in minutes derived from startTime → endTime
  int get durationMinutes {
    final startMinutes = startTime.hour * 60 + startTime.minute;
    final endMinutes = endTime.hour * 60 + endTime.minute;
    return endMinutes - startMinutes;
  }

  @override
  String toString() => 'TaskModel(id: $id, title: $title, priority: $priorityScore)';
}
